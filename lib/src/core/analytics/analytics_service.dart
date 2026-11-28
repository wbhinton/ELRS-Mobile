import 'package:aptabase_flutter/aptabase_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/settings/presentation/settings_controller.dart';

part 'analytics_service.g.dart';

@Riverpod(keepAlive: true)
AnalyticsService analyticsService(Ref ref) {
  return AnalyticsService(ref);
}

class AnalyticsService {
  final Ref _ref;
  bool _isInitialized = false;
  bool _isFirstLaunch = false;
  static const _aptabaseAppId = "A-US-0489684056";

  /// Set once, on the first launch of a fresh install.
  static const _keyFirstLaunchDone = 'analytics_first_launch_done';

  /// Set by the disclaimer screen; its presence marks an install that was
  /// already in use before [_keyFirstLaunchDone] existed.
  static const _keyDisclaimerAccepted = 'disclaimer_accepted';

  AnalyticsService(this._ref);

  /// Whether this run is the first launch of a fresh install.
  ///
  /// Aptabase rotates its anonymous user ID daily, so first launch can't be
  /// told apart from a returning pilot any other way. Sent as the
  /// `is_first_launch` property on every event of that first run, which
  /// measures activation (first launch to first flash) without identifying
  /// anyone.
  bool get isFirstLaunch => _isFirstLaunch;

  /// Initializes Aptabase. Should be called early in the app lifecycle.
  Future<void> init() async {
    if (_isInitialized) return;
    try {
      await Aptabase.init(
        _aptabaseAppId,
        const InitOptions(host: 'https://us.aptabase.com'),
      );
      _isInitialized = true;
      debugPrint('[AnalyticsService] Aptabase initialized successfully');
    } catch (e) {
      debugPrint('[AnalyticsService] Failed to initialize Aptabase: $e');
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final firstLaunch =
          !(prefs.getBool(_keyFirstLaunchDone) ?? false) &&
          !prefs.containsKey(_keyDisclaimerAccepted);
      _isFirstLaunch = firstLaunch;
      await prefs.setBool(_keyFirstLaunchDone, true);

      // Settings may not be loaded yet, so read the opt-out directly.
      if (prefs.getBool('shareAnalytics') ?? true) {
        _send('App Launched', null);
      }
    } catch (e) {
      debugPrint('[AnalyticsService] Failed to record app launch: $e');
    }
  }

  Future<void> trackEvent(
    String name, [
    Map<String, dynamic>? properties,
  ]) async {
    if (!_isInitialized) {
      debugPrint(
        '[AnalyticsService] Aptabase not initialized, dropping event: $name',
      );
      return;
    }

    final enabled = _ref.read(settingsControllerProvider).shareAnalytics;
    if (!enabled) return;

    _send(name, properties);
  }

  void _send(String name, Map<String, dynamic>? properties) {
    try {
      Aptabase.instance.trackEvent(name, {
        ...?properties,
        'is_first_launch': _isFirstLaunch,
      });
    } catch (e) {
      debugPrint('[AnalyticsService] Error tracking event $name: $e');
    }
  }
}
