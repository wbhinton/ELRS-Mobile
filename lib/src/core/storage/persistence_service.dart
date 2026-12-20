import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'dart:convert';

import '../../features/flashing/domain/flashing_profile.dart';

part 'persistence_service.g.dart';

class PersistenceService {
  final SharedPreferences _prefs;
  final FlutterSecureStorage _secure;

  static final _log = Logger('PersistenceService');

  /// Runs the startup check and migrations without letting a secure-storage
  /// failure escape. A broken Android Keystore or a locked iPhone must not
  /// take the whole service down: device discovery waits on this provider
  /// (for the manual IP, which lives in SharedPreferences), as do the
  /// disclaimer and update checks. Reads of secure data still fail where
  /// they are made, and the migrations run again the next time the provider
  /// is built (SettingsController rebuilds it on resume after a failure).
  Future<void> runStartupMigrations() async {
    await checkSecureStorageUpgrade();
    try {
      await migrateIfNeeded();
      await migrateKeychainAccessibility();
    } catch (e, st) {
      _log.warning('Secure storage unavailable at startup; continuing', e, st);
    }
  }

  /// Waits between retries of a secure-storage call the Android Keystore
  /// failed. Tests pass shorter ones.
  final List<Duration> _keystoreRetryDelays;

  PersistenceService(
    this._prefs,
    this._secure, {
    this._keystoreRetryDelays = const [
      Duration(milliseconds: 200),
      Duration(milliseconds: 600),
      Duration(milliseconds: 1500),
    ],
  });

  /// True for the Android Keystore's own failures, such as "Failed to
  /// generate key pair" with a binder TRANSACTION_FAILED. The Keystore
  /// daemon on some devices fails briefly (often just after boot), and the
  /// same call usually succeeds a moment later.
  static bool _isTransientKeystoreError(Object e) {
    if (e is! PlatformException) return false;
    final text = '${e.message} ${e.details}';
    return text.contains('KeyStoreException') ||
        text.contains('Failed to generate key pair');
  }

  /// Runs a secure-storage call, retrying transient Keystore failures.
  /// Anything else, or a Keystore failure that outlasts the retries, is
  /// rethrown as before.
  Future<T> _withKeystoreRetry<T>(Future<T> Function() call) async {
    for (var attempt = 0; ; attempt++) {
      try {
        return await call();
      } catch (e) {
        if (attempt >= _keystoreRetryDelays.length ||
            !_isTransientKeystoreError(e)) {
          rethrow;
        }
        await Future.delayed(_keystoreRetryDelays[attempt]);
      }
    }
  }

  Future<String?> _read(String key) =>
      _withKeystoreRetry(() => _secure.read(key: key));

  Future<void> _write(String key, String value) =>
      _withKeystoreRetry(() => _secure.write(key: key, value: value));

  static const _keyBindPhrase = 'flashing_bind_phrase';
  static const _keyWifiSsid = 'flashing_wifi_ssid';
  static const _keyWifiPassword = 'flashing_wifi_password';
  static const _keyManualIp = 'manual_ip';
  static const _keyDisclaimerAccepted = 'disclaimer_accepted';
  static const _keyMigrationDone = 'security_migration_v1_done';
  static const _keyWifiOnInterval = 'flashing_wifi_on_interval';
  static const _keyProfiles = 'flashing_profiles';
  static const _keyActiveProfileId = 'active_profile_id';
  static const _keyAppUpdateLastCheck = 'app_update_last_check';
  static const _keyAppUpdateSkippedVersionCode =
      'app_update_skipped_version_code';
  static const _keySecureDataLost = 'secure_storage_data_lost';
  static const _keyKeychainFirstUnlockDone = 'keychain_first_unlock_v1_done';

  /// Every key kept in secure storage.
  static const _secureKeys = [
    _keyProfiles,
    _keyActiveProfileId,
    _keyBindPhrase,
    _keyWifiSsid,
    _keyWifiPassword,
  ];

  /// Records whether flutter_secure_storage v11 found data it can no longer
  /// decrypt: an install that went straight from a v9 build (before 1.0.44)
  /// to this one, skipping the v10 build that migrates the cipher. That data
  /// (bind phrase, Wi-Fi credentials, profiles) is discarded on first access,
  /// so this must run before anything reads or writes secure storage.
  Future<void> checkSecureStorageUpgrade() async {
    try {
      final status = await _withKeystoreRetry(_secure.checkUpgradeStatus);
      if (!status.hasDataLoss) return;
      await _prefs.setBool(_keySecureDataLost, true);
      await Sentry.captureMessage(
        'Secure storage data lost on upgrade: $status',
        level: SentryLevel.warning,
      );
    } catch (e, st) {
      // Never block startup on a diagnostic check.
      await Sentry.captureException(e, stackTrace: st);
    }
  }

  /// True until the user has been told their saved settings were lost.
  bool get secureDataLostOnUpgrade =>
      _prefs.getBool(_keySecureDataLost) ?? false;

  Future<void> clearSecureDataLostNotice() async {
    await _prefs.remove(_keySecureDataLost);
  }

  /// Migrates sensitive data from SharedPreferences to SecureStorage once.
  Future<void> migrateIfNeeded() async {
    if (!(_prefs.getBool(_keyMigrationDone) ?? false)) {
      final oldPhrase = _prefs.getString(_keyBindPhrase);
      final oldSsid = _prefs.getString(_keyWifiSsid);
      final oldPass = _prefs.getString(_keyWifiPassword);

      if (oldPhrase != null) {
        await _write(_keyBindPhrase, oldPhrase);
      }
      if (oldSsid != null) {
        await _write(_keyWifiSsid, oldSsid);
      }
      if (oldPass != null) {
        await _write(_keyWifiPassword, oldPass);
      }

      // Clean up old plain-text data
      await _prefs.remove(_keyBindPhrase);
      await _prefs.remove(_keyWifiSsid);
      await _prefs.remove(_keyWifiPassword);

      await _prefs.setBool(_keyMigrationDone, true);
    }

    final existingProfiles = await getProfiles();
    if (existingProfiles.isEmpty) {
      final legacyPhrase = await _read(_keyBindPhrase) ?? '';
      final legacySsid = await _read(_keyWifiSsid) ?? '';
      final legacyPass = await _read(_keyWifiPassword) ?? '';

      final defaultProfile = FlashingProfile(
        id: 'default',
        name: 'Default Profile',
        bindPhrase: legacyPhrase,
        wifiSsid: legacySsid,
        wifiPassword: legacyPass,
        defaultDomain2400: _prefs.getInt('defaultDomain2400') ?? 0,
        defaultDomain900: _prefs.getInt('defaultDomain900') ?? 1,
        wifiOnInterval: _prefs.getInt(_keyWifiOnInterval) ?? 60,
      );

      await saveProfiles([defaultProfile]);
      await setActiveProfileId('default');
    }
  }

  /// Moves iOS Keychain items to [secureStorageIOSOptions]' accessibility.
  ///
  /// Items written before the switch to `first_unlock` are still
  /// `WhenUnlocked`, so they stay unreadable while the phone is locked until
  /// written again: the plugin moves an item to the requested level when it
  /// rewrites it. Runs once, on iOS only.
  Future<void> migrateKeychainAccessibility() async {
    if (defaultTargetPlatform != TargetPlatform.iOS) return;
    if (_prefs.getBool(_keyKeychainFirstUnlockDone) ?? false) return;
    for (final key in _secureKeys) {
      final value = await _read(key);
      if (value != null) await _write(key, value);
    }
    await _prefs.setBool(_keyKeychainFirstUnlockDone, true);
  }

  Future<void> saveProfiles(List<FlashingProfile> profiles) async {
    final jsonList = profiles.map((p) => p.toJson()).toList();
    final jsonString = json.encode(jsonList);
    await _write(_keyProfiles, jsonString);
  }

  Future<List<FlashingProfile>> getProfiles() async {
    final jsonString = await _read(_keyProfiles);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }
    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList
          .map((j) => FlashingProfile.fromJson(j as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> setActiveProfileId(String id) async {
    await _write(_keyActiveProfileId, id);
  }

  Future<String?> getActiveProfileId() async {
    return await _read(_keyActiveProfileId);
  }

  Future<void> saveManualIp(String ip) async {
    await _prefs.setString(_keyManualIp, ip);
  }

  String? loadManualIp() {
    return _prefs.getString(_keyManualIp);
  }

  Future<void> setBindPhrase(String value) async {
    await _write(_keyBindPhrase, value);
  }

  Future<String> getBindPhrase() async {
    return await _read(_keyBindPhrase) ?? '';
  }

  Future<void> setWifiSsid(String value) async {
    await _write(_keyWifiSsid, value);
  }

  Future<void> setWifiPassword(String value) async {
    await _write(_keyWifiPassword, value);
  }

  bool hasAcceptedDisclaimer() {
    return _prefs.getBool(_keyDisclaimerAccepted) ?? false;
  }

  Future<void> setDisclaimerAccepted() async {
    await _prefs.setBool(_keyDisclaimerAccepted, true);
  }

  Future<void> setWifiOnInterval(int value) async {
    await _prefs.setInt(_keyWifiOnInterval, value);
  }

  DateTime? getLastUpdateCheck() {
    final millis = _prefs.getInt(_keyAppUpdateLastCheck);
    return millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  Future<void> setLastUpdateCheck(DateTime value) async {
    await _prefs.setInt(_keyAppUpdateLastCheck, value.millisecondsSinceEpoch);
  }

  int? getSkippedUpdateVersionCode() {
    return _prefs.getInt(_keyAppUpdateSkippedVersionCode);
  }

  Future<void> setSkippedUpdateVersionCode(int value) async {
    await _prefs.setInt(_keyAppUpdateSkippedVersionCode, value);
  }
}

/// iOS can launch the app in the background before the user unlocks the
/// phone (prewarming). With the default `WhenUnlocked` accessibility, reading
/// the Keychain then fails with errSecInteractionNotAllowed (-25308).
/// `first_unlock` items stay readable once the phone has been unlocked since
/// boot, and, unlike the `_this_device` variant, still move to a new phone
/// through encrypted backups.
const secureStorageIOSOptions = IOSOptions(
  accessibility: KeychainAccessibility.first_unlock,
);

// No automatic retry: Riverpod's backoff would hold every `.future` read
// pending for about 40 seconds while the Keychain is locked. A failure
// surfaces at once instead, and SettingsController rebuilds this provider
// when the app is resumed.
Duration? _noRetry(int retryCount, Object error) => null;

// Kept alive: every caller reads it without listening, and startup checks
// and migrations must run once per launch, before any other storage access.
@Riverpod(keepAlive: true, retry: _noRetry)
Future<PersistenceService> persistenceService(Ref ref) async {
  final prefs = await SharedPreferences.getInstance();
  const secure = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: secureStorageIOSOptions,
  );
  final service = PersistenceService(prefs, secure);
  await service.runStartupMigrations();
  return service;
}
