import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/networking/connectivity_service.dart';
import '../../../core/storage/firmware_cache_service.dart';
import '../../../core/utils/binding_phrase_utils.dart';
import '../../../core/utils/screen_wakelock.dart';
import '../../../core/utils/validation_utils.dart';
import '../../config/domain/device_identity.dart';
import '../../config/presentation/config_view_model.dart';
import '../../config/state/connected_backpack_provider.dart';
import '../../flashing/data/device_repository.dart';
import '../../flashing/domain/flash_error.dart';
import '../../../core/networking/connection_repository.dart';
import '../../flashing/domain/flashing_profile.dart';
import '../../flashing/state/flashing_provider.dart';
import '../../settings/presentation/settings_controller.dart';
import '../application/backpack_flash_guards.dart';
import '../data/backpack_catalog_loader.dart';
import '../domain/backpack_target.dart';
import '../utils/backpack_firmware_builder.dart';

part 'backpack_flash_controller.freezed.dart';
part 'backpack_flash_controller.g.dart';

enum BackpackFlashStatus {
  idle,
  unpacking,
  building,
  uploading,
  finalizing,
  success,
  error,
  awaitingConfirmation,
}

@freezed
abstract class BackpackFlashState with _$BackpackFlashState {
  const factory BackpackFlashState({
    @Default(DeviceKind.txBackpack) DeviceKind selectedKind,
    String? selectedVendor,
    BackpackTarget? selectedTarget,

    /// True while [selectedTarget] was filled in from the connected Backpack
    /// rather than picked by the pilot. Only an auto-filled target is
    /// replaced when a different Backpack connects.
    @Default(false) bool targetAutoSelected,
    String? selectedVersion,

    /// Every entry of the selected release's catalog, any kind.
    @Default([]) List<BackpackTarget> catalog,
    @Default(BackpackFlashStatus.idle) BackpackFlashStatus status,
    @Default(0.0) double progress,
    FlashError? error,

    /// Set while [status] is `awaitingConfirmation`.
    BackpackPendingCheck? pendingCheck,
    FieldValidationError? bindPhraseError,
    FieldValidationError? wifiSsidError,
    FieldValidationError? wifiPasswordError,
    String? autosavingField,
  }) = _BackpackFlashState;
}

/// Flashes a Backpack from a cached release. Bind phrase, Wi-Fi and interval
/// are read from the active profile when the flash runs, never from this
/// state, so the RX/TX form and this one always agree.
@Riverpod(keepAlive: true)
class BackpackFlashController extends _$BackpackFlashController {
  static final _log = Logger('BackpackFlashController');

  // The device writes, verifies and reboots after the last byte with no
  // progress signal, so the upload is capped below 1.0 and the remainder is
  // an indeterminate "finalizing" step.
  static const _uploadRangeStart = 0.66;
  static const _uploadRangeEnd = 0.95;
  static const _defaultWifiOnInterval = 60;

  static const _busy = {
    BackpackFlashStatus.unpacking,
    BackpackFlashStatus.building,
    BackpackFlashStatus.uploading,
    BackpackFlashStatus.finalizing,
  };

  /// True from the first line of [flash] to its return, so a second tap that
  /// lands before the status turns busy cannot start a second upload.
  bool _flashInFlight = false;

  /// True while this controller set [isFlashingProvider]; the lock is only
  /// ever released by its owner.
  bool _holdsFlashLock = false;

  @override
  BackpackFlashState build() => const BackpackFlashState();

  void _acquireFlashLock() {
    ref.read(isFlashingProvider.notifier).setFlashing(true);
    _holdsFlashLock = true;
  }

  void _releaseFlashLock() {
    if (!_holdsFlashLock) return;
    ref.read(isFlashingProvider.notifier).setFlashing(false);
    _holdsFlashLock = false;
  }

  /// Releases the lock a device-reported mismatch left held, unless a flash is
  /// running right now.
  void _releaseIdleFlashLock() {
    if (!_flashInFlight) _releaseFlashLock();
  }

  FlashingProfile _activeProfile() {
    final settings = ref.read(settingsControllerProvider);
    return settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );
  }

  // --- Selection ---

  /// Switches the Backpack type. Ignored for kinds the app cannot flash yet.
  void selectKind(DeviceKind kind) {
    if (!kEnabledBackpackKinds.contains(kind)) return;
    _releaseIdleFlashLock();
    state = state.copyWith(
      selectedKind: kind,
      selectedVendor: null,
      selectedTarget: null,
      targetAutoSelected: false,
      status: BackpackFlashStatus.idle,
      error: null,
      pendingCheck: null,
    );
  }

  void selectVendor(String? vendor) {
    _releaseIdleFlashLock();
    state = state.copyWith(
      selectedVendor: vendor,
      selectedTarget: null,
      targetAutoSelected: false,
      status: BackpackFlashStatus.idle,
      error: null,
      pendingCheck: null,
    );
  }

  void selectTarget(BackpackTarget? target) => _applyTarget(target);

  void _applyTarget(BackpackTarget? target, {bool auto = false}) {
    _releaseIdleFlashLock();
    state = state.copyWith(
      selectedTarget: target,
      targetAutoSelected: auto && target != null,
      selectedVendor: target?.vendorName ?? state.selectedVendor,
      status: BackpackFlashStatus.idle,
      error: null,
      pendingCheck: null,
    );
  }

  /// Selects a cached release and loads its catalog. The selected target is
  /// kept only if the new catalog still has an entry with the same vendor and
  /// target key; otherwise it is cleared without a notice.
  Future<void> selectVersion(String? version) async {
    _releaseIdleFlashLock();
    state = state.copyWith(
      selectedVersion: version,
      status: BackpackFlashStatus.idle,
      error: null,
      pendingCheck: null,
    );

    var catalog = const <BackpackTarget>[];
    if (version != null) {
      try {
        final zip = await ref
            .read(firmwareCacheServiceProvider)
            .getBackpackZipFile(version);
        if (zip != null) catalog = await loadBackpackCatalog(zip.path);
      } catch (e, st) {
        _log.warning('Failed to read the Backpack catalog of $version', e, st);
        if (state.selectedVersion == version) {
          state = state.copyWith(
            catalog: const [],
            selectedTarget: null,
            status: BackpackFlashStatus.error,
            error: FlashFailed(_describe(e)),
          );
        }
        return;
      }
    }
    if (state.selectedVersion != version) return;

    final previous = state.selectedTarget;
    final revalidated = previous == null
        ? null
        : catalog
              .where(
                (t) =>
                    t.isSelectable &&
                    t.vendorKey == previous.vendorKey &&
                    t.targetKey == previous.targetKey,
              )
              .firstOrNull;
    _log.info(
      'Selected Backpack $version: ${catalog.length} catalog entries, '
      'target ${revalidated == null ? 'cleared' : 'kept'}',
    );
    state = state.copyWith(
      catalog: catalog,
      selectedTarget: revalidated,
      targetAutoSelected: revalidated != null && state.targetAutoSelected,
      selectedVendor: revalidated?.vendorName ?? state.selectedVendor,
    );
  }

  /// Selects the kind of the connected Backpack when the app can flash it, then
  /// its product when exactly one catalog entry matches the reported
  /// `product_name`.
  ///
  /// Never overrides a target the pilot picked by hand. A target that was
  /// itself auto-filled is replaced when a different Backpack connects, so
  /// moving between Backpacks doesn't leave the previous one's target behind.
  /// Nothing changes while a flash is running.
  void autoSelectFromConnectedBackpack() {
    if (_flashInFlight) return;
    final identity = ref.read(connectedBackpackProvider);
    if (identity == null) return;

    final kind = identity.kind;
    if (kind != null) {
      if (!kEnabledBackpackKinds.contains(kind)) return;
      if (kind != state.selectedKind) selectKind(kind);
    }

    final productName = identity.productName?.toLowerCase();
    if (productName == null) return;
    final current = state.selectedTarget;
    if (current != null &&
        (!state.targetAutoSelected ||
            current.productName.toLowerCase() == productName)) {
      return;
    }
    final matches = [
      for (final t in state.catalog)
        if (t.isSelectable &&
            t.kind == state.selectedKind &&
            t.productName.toLowerCase() == productName)
          t,
    ];
    if (matches.length == 1) {
      _log.info('Auto-selected Backpack ${matches.single.targetKey}');
      _applyTarget(matches.single, auto: true);
    }
  }

  // --- Profile options ---

  Future<void> setBindPhrase(String value) async {
    final error = ValidationUtils.validateBindPhrase(value);
    state = state.copyWith(bindPhraseError: error);
    if (error != null) return;
    await ref
        .read(settingsControllerProvider.notifier)
        .updateActiveProfileWith((p) => p.copyWith(bindPhrase: value));
    _triggerAutosaveFeedback('bindPhrase');
  }

  Future<void> setWifiSsid(String value) async {
    final error = ValidationUtils.validateSsid(value);
    state = state.copyWith(wifiSsidError: error);
    if (error != null) return;
    await ref
        .read(settingsControllerProvider.notifier)
        .updateActiveProfileWith((p) => p.copyWith(wifiSsid: value));
    _triggerAutosaveFeedback('wifiSsid');
  }

  Future<void> setWifiPassword(String value) async {
    final error = ValidationUtils.validatePassword(value);
    state = state.copyWith(wifiPasswordError: error);
    if (error != null) return;
    await ref
        .read(settingsControllerProvider.notifier)
        .updateActiveProfileWith((p) => p.copyWith(wifiPassword: value));
    _triggerAutosaveFeedback('wifiPassword');
  }

  Future<void> setWifiOnInterval(int value) async {
    await ref
        .read(settingsControllerProvider.notifier)
        .updateActiveProfileWith((p) => p.copyWith(wifiOnInterval: value));
    _triggerAutosaveFeedback('wifiOnInterval');
  }

  void _triggerAutosaveFeedback(String field) {
    if (!ref.mounted) return;
    state = state.copyWith(autosavingField: field);
    Future.delayed(const Duration(seconds: 1), () {
      if (ref.mounted && state.autosavingField == field) {
        state = state.copyWith(autosavingField: null);
      }
    });
  }

  // --- Flashing ---

  void _onUploadProgress(int sent, int total) {
    if (total <= 0) return;
    if (sent >= total) {
      state = state.copyWith(status: BackpackFlashStatus.finalizing);
    } else {
      state = state.copyWith(
        status: BackpackFlashStatus.uploading,
        progress:
            _uploadRangeStart +
            (sent / total) * (_uploadRangeEnd - _uploadRangeStart),
      );
    }
  }

  /// Runs the pre-flight and, if it passes, builds and uploads the image.
  ///
  /// [force] re-uploads with the device's target check bypassed;
  /// [targetConfirmed] accepts an unverifiable target without forcing;
  /// [ignoreMissingBindPhrase] acknowledges flashing with no bind phrase.
  Future<void> flash({
    bool force = false,
    bool targetConfirmed = false,
    bool ignoreMissingBindPhrase = false,
  }) async {
    if (_flashInFlight || _busy.contains(state.status)) return;
    _flashInFlight = true;
    try {
      await _flash(
        force: force,
        targetConfirmed: targetConfirmed,
        ignoreMissingBindPhrase: ignoreMissingBindPhrase,
      );
    } finally {
      _flashInFlight = false;
    }
  }

  Future<void> _flash({
    required bool force,
    required bool targetConfirmed,
    required bool ignoreMissingBindPhrase,
  }) async {
    final target = state.selectedTarget;
    final version = state.selectedVersion;
    final profile = _activeProfile();
    final zip = version == null
        ? null
        : await ref
              .read(firmwareCacheServiceProvider)
              .getBackpackZipFile(version);

    final preflight = evaluateBackpackPreflight(
      selectedKind: state.selectedKind,
      target: target,
      version: version,
      backpack: ref.read(connectedBackpackProvider),
      rxTxConnected: ref.read(configViewModelProvider).value != null,
      catalog: state.catalog,
      isCached: zip != null,
      bindPhrase: profile.bindPhrase,
      ignoreMissingBindPhrase: ignoreMissingBindPhrase,
      force: force,
      targetConfirmed: targetConfirmed,
    );

    switch (preflight) {
      case PreflightBlocked(:final error):
        _log.info('Backpack flash blocked: ${error.code}');
        // A blocked retry after a device mismatch must not leave the lock
        // held with nothing running.
        _releaseFlashLock();
        state = state.copyWith(
          status: BackpackFlashStatus.error,
          error: error,
          pendingCheck: null,
        );
        // The screen disables FLASH for a wrong device, so reaching this is a
        // race worth seeing in the data.
        if (error is WrongDeviceKind) {
          _trackError(target, version, null, error.code, error.code);
        }
        return;
      case PreflightConfirm(:final check):
        state = state.copyWith(
          status: BackpackFlashStatus.awaitingConfirmation,
          error: null,
          pendingCheck: check,
        );
        return;
      case PreflightPass(:final targetCheck):
        await _upload(
          target: target!,
          version: version!,
          zipPath: zip!.path,
          profile: profile,
          force: force,
          targetCheck: targetCheck,
        );
    }
  }

  Future<void> _upload({
    required BackpackTarget target,
    required String version,
    required String zipPath,
    required FlashingProfile profile,
    required bool force,
    required BackpackTargetCheck targetCheck,
  }) async {
    final connectivity = ref.read(connectivityServiceProvider.notifier);
    final wakelock = ref.read(screenWakelockProvider);

    state = state.copyWith(
      status: BackpackFlashStatus.unpacking,
      progress: 0.0,
      error: null,
      pendingCheck: null,
    );
    ref.read(analyticsServiceProvider).trackEvent('Backpack Flash Started', {
      ..._eventFields(target, version, targetCheck),
      'force': force,
    });
    int? imageSize;
    var uploadRetries = 0;

    try {
      _acquireFlashLock();
      await wakelock.enable();
      // Give heartbeats a chance to cancel and the device to settle.
      await Future<void>.delayed(const Duration(milliseconds: 300));

      _log.info(
        'Flashing Backpack $version ${target.targetKey} '
        '(${target.firmware}, ${target.platform}), check=${targetCheck.code}',
      );
      state = state.copyWith(
        status: BackpackFlashStatus.building,
        progress: 0.33,
      );
      final payload = await compute(
        buildBackpackUploadPayload,
        BackpackBuildRequest(
          zipPath: zipPath,
          firmware: target.firmware,
          platform: target.platform,
          productName: target.productName,
          uid: profile.bindPhrase.isEmpty
              ? const []
              : BindingPhraseUtils.generateUid(profile.bindPhrase),
          wifiSsid: profile.wifiSsid,
          wifiPassword: profile.wifiPassword,
          wifiOnInterval: profile.wifiOnInterval == 0
              ? _defaultWifiOnInterval
              : profile.wifiOnInterval,
        ),
      );
      _log.info(
        'Built ${payload.filename}: ${payload.bytes.length} bytes '
        '(image ${payload.imageLength})',
      );
      imageSize = payload.bytes.length;

      state = state.copyWith(
        status: BackpackFlashStatus.uploading,
        progress: _uploadRangeStart,
      );
      await connectivity.ensureBound();

      // Every device request goes to the stored address. If a Wi-Fi change
      // cleared it, restore it from the connected Backpack rather than
      // sending the upload with no host.
      if (ref.read(targetIpProvider) case null || '') {
        final ip = ref.read(connectedBackpackProvider)?.ip;
        if (ip == null || ip.isEmpty) throw const _DeviceAddressLost();
        _log.warning('Device address was cleared; restoring $ip.');
        ref.read(targetIpProvider.notifier).updateIp(ip);
      }

      final deviceRepo = ref.read(deviceRepositoryProvider);
      try {
        // No `platform`: the payload is already encoded for the device, and
        // the repository would gzip an ESP8285 image a second time.
        await deviceRepo.flashFirmware(
          payload.bytes,
          payload.filename,
          force: force,
          onSendProgress: _onUploadProgress,
          onUploadRetry: () => uploadRetries++,
        );
      } catch (e) {
        // A device that still reports a mismatch despite the force arg has
        // the image freshly buffered, so commit it via /forceupdate now.
        if (!force || !e.toString().contains('mismatch')) rethrow;
        _log.info('Device reported mismatch on forced upload, confirming...');
        await deviceRepo.confirmForceUpdate();
      }

      _releaseFlashLock();
      state = state.copyWith(
        status: BackpackFlashStatus.success,
        progress: 1.0,
      );
      _log.info('Backpack flash confirmed by the device');
      ref.read(analyticsServiceProvider).trackEvent('Backpack Flashed', {
        ..._eventFields(target, version, targetCheck),
        'uploadRetries': uploadRetries,
      });
    } catch (e) {
      final isMismatch = e.toString().contains('mismatch');
      _log.warning('Backpack flash failed: ${isMismatch ? 'mismatch' : e}');

      // A mismatch keeps the flashing lock so background polling cannot clear
      // the image the device just buffered.
      if (!isMismatch) _releaseFlashLock();

      final detail = _describe(e);
      final FlashError? error = isMismatch
          ? null
          : e is _DeviceAddressLost
          ? const DeviceAddressMissing()
          : e is FlashUnconfirmedException
          ? FlashUnconfirmed(e.cause)
          : e is UploadInterruptedException
          ? UploadInterrupted(e.cause)
          // The builder's own checks: the device was never sent anything.
          : e is FormatException
          ? FlashFailed(detail)
          : switch (failureCode(e)) {
              'no_host' => const DeviceAddressMissing(),
              'wrong_magic_byte' => ImageRejectedByDevice(detail),
              'not_enough_space' => ImageTooLargeForDevice(detail),
              _ => FlashFailed(detail),
            };

      state = isMismatch
          ? state.copyWith(
              status: BackpackFlashStatus.awaitingConfirmation,
              error: null,
              progress: 0.0,
              pendingCheck: TargetMismatch(
                deviceTarget: ref.read(connectedBackpackProvider)?.target,
                selectedFirmware: target.firmware,
                selectedProduct: target.productName,
                reportedByDevice: true,
              ),
            )
          : state.copyWith(
              status: BackpackFlashStatus.error,
              error: error,
              progress: 0.0,
            );
      _trackError(
        target,
        version,
        targetCheck,
        error?.code ?? 'target_mismatch',
        detail,
        errorCode: e is FormatException ? 'invalid_image' : failureCode(e),
        force: force,
        imageSize: imageSize,
        uploadRetries: uploadRetries,
      );
    } finally {
      try {
        await connectivity.ensureBound();
      } finally {
        await wakelock.disable();
      }
    }
  }

  /// The failure text a user would paste into a bug report. A
  /// [FormatException] from the builder carries only its message.
  static String _describe(Object e) =>
      e is FormatException ? e.message : describeFailure(e);

  Map<String, Object> _eventFields(
    BackpackTarget target,
    String version,
    BackpackTargetCheck? targetCheck,
  ) => {
    'type': target.kind.mdnsType ?? 'backpack',
    'target': target.targetKey,
    'firmware': target.firmware,
    'version': version,
    'platform': target.platform,
    if (targetCheck != null) 'targetCheck': targetCheck.code,
    // What the Backpack itself reported, to learn the names factory
    // firmware uses for targets the catalog doesn't know.
    'deviceTarget': ref.read(connectedBackpackProvider)?.target ?? 'Unknown',
  };

  void _trackError(
    BackpackTarget? target,
    String? version,
    BackpackTargetCheck? targetCheck,
    String errorType,
    String error, {
    String? errorCode,
    bool? force,
    int? imageSize,
    int? uploadRetries,
  }) {
    ref.read(analyticsServiceProvider).trackEvent('Backpack Flash Error', {
      'type': (target?.kind ?? state.selectedKind).mdnsType ?? 'backpack',
      if (target != null) ...{
        'target': target.targetKey,
        'firmware': target.firmware,
        'platform': target.platform,
      },
      'version': ?version,
      if (targetCheck != null) 'targetCheck': targetCheck.code,
      'errorType': errorType,
      'errorCode': errorCode ?? errorType,
      'error': error,
      'force': ?force,
      'imageSize': ?imageSize,
      'uploadRetries': ?uploadRetries,
    });
  }

  void resetStatus() {
    _releaseIdleFlashLock();
    state = state.copyWith(
      status: BackpackFlashStatus.idle,
      error: null,
      pendingCheck: null,
      progress: 0.0,
    );
  }

  /// Re-uploads with the device's target check bypassed, confirming through
  /// `/forceupdate` only if the device still reports a mismatch.
  Future<void> forceFlash() =>
      flash(force: true, ignoreMissingBindPhrase: true);

  /// Flashes after the pilot accepted that the target could not be verified.
  Future<void> confirmUnverifiedTarget() =>
      flash(targetConfirmed: true, ignoreMissingBindPhrase: true);
}

/// The device address was lost and no connected Backpack could restore it.
class _DeviceAddressLost implements Exception {
  const _DeviceAddressLost();

  @override
  String toString() => 'No device address';
}
