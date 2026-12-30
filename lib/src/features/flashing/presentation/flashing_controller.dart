import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:logging/logging.dart';

import '../application/firmware_patcher.dart';
import '../domain/patch_configuration.dart';
import '../data/firmware_repository.dart';
import '../data/device_repository.dart';
import '../data/local_firmware_source.dart';
import '../utils/local_firmware.dart';
import '../domain/flashing_profile.dart';

import '../../../core/storage/firmware_cache_service.dart';
import '../domain/target_definition.dart';
import '../utils/target_resolver.dart';
import '../../../core/utils/binding_phrase_utils.dart';

import 'package:archive/archive.dart';

import '../../../core/storage/persistence_service.dart';

import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

import 'dart:io';

import '../../../core/utils/screen_wakelock.dart';

import '../../settings/presentation/settings_controller.dart';
import '../../../core/utils/validation_utils.dart';

import '../state/flashing_provider.dart';
import '../../../core/networking/connectivity_service.dart';
import '../../../core/analytics/analytics_service.dart';
import '../../config/presentation/config_view_model.dart';
import '../../config/domain/runtime_config_model.dart';
import '../../../core/networking/connection_repository.dart';
import '../data/targets_provider.dart';
import '../utils/chip_family.dart';
import '../domain/device_kind_guard.dart';
import '../utils/device_target_match.dart';
import '../utils/regulatory_domain.dart';
import '../domain/flash_error.dart';
import '../../config/domain/device_identity.dart';
import '../../config/state/connected_backpack_provider.dart';

part 'flashing_controller.freezed.dart';
part 'flashing_controller.g.dart';

enum FlashingStatus {
  idle,
  locating,
  unpacking,
  downloading,
  building,
  uploading,
  finalizing,
  success,
  downloadSuccess,
  error,
  mismatch,
}

@freezed
abstract class FlashingState with _$FlashingState {
  const factory FlashingState({
    String? selectedDeviceType,
    String? selectedVendor,
    String? selectedFrequency,
    TargetDefinition? selectedTarget,

    /// True while [selectedTarget] was filled in from the connected device
    /// rather than picked by the pilot. Only an auto-filled target is
    /// replaced when a different device connects.
    @Default(false) bool targetAutoSelected,
    String? selectedVersion,
    @Default(FlashingStatus.idle) FlashingStatus status,
    @Default(0.0) double progress,
    FlashError? error,
    @Default('') String bindPhrase,
    @Default('') String wifiSsid,
    @Default('') String wifiPassword,
    @Default(0) int regulatoryDomain,

    /// A dual-band target's 2.4GHz region, set separately from its sub-GHz
    /// domain ([regulatoryDomain]); see `regulatory_domain.dart`.
    @Default(0) int region2400,
    @Default(60) int wifiOnInterval,
    String? autosavingField,
    FieldValidationError? bindPhraseError,
    FieldValidationError? wifiSsidError,
    FieldValidationError? wifiPasswordError,

    /// Name of the local file being flashed (see
    /// [FlashingController.flashLocalFirmware]); null for a catalog flash.
    String? localFirmwareName,
  }) = _FlashingState;
}

@Riverpod(keepAlive: true)
class FlashingController extends _$FlashingController {
  static final _log = Logger('FlashingController');

  /// Size of the last payload built, for the flash error event.
  int? _lastImageSize;

  /// Upload retries in the current flash; see `DeviceRepository.flashFirmware`.
  int _uploadRetries = 0;

  /// The last local file picked, kept so Force Flash can send it again.
  LocalFirmware? _localFirmware;

  // The device write/verify/reboot that happens after the upload finishes
  // has no progress signal of its own, so the upload phase is capped below
  // 1.0 and the remainder is shown as an indeterminate "finalizing" step.
  static const _uploadRangeStart = 0.66;
  static const _uploadRangeEnd = 0.95;

  @override
  FlashingState build() {
    ref.listen(settingsControllerProvider, (previous, next) {
      final prevActive = previous?.profiles.firstWhere(
        (p) => p.id == previous.activeProfileId,
        orElse: () => const FlashingProfile(id: '', name: ''),
      );
      final nextActive = next.profiles.firstWhere(
        (p) => p.id == next.activeProfileId,
        orElse: () => const FlashingProfile(id: '', name: ''),
      );

      if (prevActive != nextActive) {
        final is2G4 = state.selectedTarget?.is2400Mhz ?? true;
        final regDomain = is2G4
            ? nextActive.defaultDomain2400
            : nextActive.defaultDomain900;

        state = state.copyWith(
          bindPhrase: nextActive.bindPhrase,
          wifiSsid: nextActive.wifiSsid,
          wifiPassword: nextActive.wifiPassword,
          regulatoryDomain: regDomain,
          region2400: dualBandRegion2400For(nextActive),
          wifiOnInterval: nextActive.wifiOnInterval == 0
              ? 60
              : nextActive.wifiOnInterval,
        );
      }

      // Still listen to global wifiOnInterval
      if (previous?.wifiOnInterval != next.wifiOnInterval) {
        state = state.copyWith(wifiOnInterval: next.wifiOnInterval);
      }
    });

    // Initialize with current settings values
    final settings = ref.read(settingsControllerProvider);
    final activeProfile = settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );
    final initialRegDomain = activeProfile.defaultDomain2400;

    return FlashingState(
      bindPhrase: activeProfile.bindPhrase,
      wifiSsid: activeProfile.wifiSsid,
      wifiPassword: activeProfile.wifiPassword,
      regulatoryDomain: initialRegDomain,
      region2400: dualBandRegion2400For(activeProfile),
      wifiOnInterval: activeProfile.wifiOnInterval == 0
          ? 60
          : activeProfile.wifiOnInterval,
    );
  }

  Future<void> loadSavedOptions() async {
    final settings = ref.read(settingsControllerProvider);
    final activeProfile = settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );

    final is2G4 = state.selectedTarget?.is2400Mhz ?? true;
    final regDomain = is2G4
        ? activeProfile.defaultDomain2400
        : activeProfile.defaultDomain900;

    state = state.copyWith(
      bindPhrase: activeProfile.bindPhrase,
      wifiSsid: activeProfile.wifiSsid,
      wifiPassword: activeProfile.wifiPassword,
      regulatoryDomain: regDomain,
      region2400: dualBandRegion2400For(activeProfile),
      wifiOnInterval: activeProfile.wifiOnInterval == 0
          ? 60
          : activeProfile.wifiOnInterval,
    );
  }

  /// Fills the target in from the connected device.
  ///
  /// Runs whenever the device config arrives. A target the pilot picked by
  /// hand is never replaced; one that was itself auto-filled is replaced when
  /// a different product connects, so moving between receivers doesn't leave
  /// the previous one's target behind.
  Future<void> autoSelectFromConnectedDevice() async {
    if (state.selectedTarget != null && !state.targetAutoSelected) return;
    await _selectConnectedDeviceTarget();
  }

  /// Switches to the connected device's target, replacing whatever is
  /// selected — including a target the pilot picked by hand.
  ///
  /// Returns whether a target was found for the device.
  Future<bool> useConnectedDeviceTarget() => _selectConnectedDeviceTarget();

  Future<bool> _selectConnectedDeviceTarget() async {
    // Never swap the target out from under an upload in progress.
    if (_isFlashInProgress) return false;

    final configState = ref.read(configViewModelProvider);
    if (!configState.hasValue || configState.value == null) return false;
    final deviceName = configState.value!.effectiveProductName;
    if (isGenericDeviceName(deviceName)) return false;

    final current = state.selectedTarget;
    if (current != null && targetMatchesDevice(current, deviceName)) {
      return true;
    }

    try {
      final targets = await ref.read(targetsProvider.future);
      final match = findTargetForDevice(targets, deviceName);
      if (match == null) {
        _log.warning('No matching target found for device name: $deviceName');
        return false;
      }
      if (_isFlashInProgress) return false;

      selectTarget(match);
      state = state.copyWith(
        selectedDeviceType: match.deviceType,
        selectedVendor: match.vendor,
        selectedFrequency: match.frequencyType,
        targetAutoSelected: true,
      );
      _prefillDomainsFromDevice(configState.value!, match);
      _log.info('Auto-selected target: ${match.name}');
      return true;
    } catch (e) {
      _log.warning('Could not auto-select target, Error: $e');
      return false;
    }
  }

  bool get _isFlashInProgress => switch (state.status) {
    FlashingStatus.locating ||
    FlashingStatus.unpacking ||
    FlashingStatus.downloading ||
    FlashingStatus.building ||
    FlashingStatus.uploading ||
    FlashingStatus.finalizing => true,
    FlashingStatus.idle ||
    FlashingStatus.success ||
    FlashingStatus.downloadSuccess ||
    FlashingStatus.error ||
    FlashingStatus.mismatch => false,
  };

  void selectDeviceType(String? type) {
    state = state.copyWith(
      selectedDeviceType: type,
      selectedVendor: null,
      selectedFrequency: null,
      selectedTarget: null,
      targetAutoSelected: false,
      status: FlashingStatus.idle,
      error: null,
    );
  }

  void selectVendor(String? vendor) {
    state = state.copyWith(
      selectedVendor: vendor,
      selectedFrequency: null,
      selectedTarget: null,
      targetAutoSelected: false,
      status: FlashingStatus.idle,
      error: null,
    );
  }

  void selectFrequency(String? freq) {
    state = state.copyWith(
      selectedFrequency: freq,
      selectedTarget: null,
      targetAutoSelected: false,
      status: FlashingStatus.idle,
      error: null,
    );
  }

  void selectTarget(TargetDefinition? target) {
    String? updatedVersion = state.selectedVersion;

    // If switching to an STM32 target, clear the version if it's a 4.x release
    // (STM32 support was dropped in ELRS v4.0.0)
    if (target?.platform == 'stm32' &&
        updatedVersion != null &&
        (updatedVersion.startsWith('4.') || updatedVersion.startsWith('v4.'))) {
      updatedVersion = null;
    }

    final settings = ref.read(settingsControllerProvider);
    final activeProfile = settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );
    final is2G4 = target?.is2400Mhz ?? true;
    final regDomain = is2G4
        ? activeProfile.defaultDomain2400
        : activeProfile.defaultDomain900;

    state = state.copyWith(
      selectedTarget: target,
      targetAutoSelected: false,
      selectedVersion: updatedVersion,
      regulatoryDomain: regDomain,
      region2400: dualBandRegion2400For(activeProfile),
      status: FlashingStatus.idle,
      error: null,
    );
  }

  void selectVersion(String? version) {
    state = state.copyWith(selectedVersion: version);
    _clearDomainError();
  }

  /// Drops a "domain needs a newer version" error once the version or domain
  /// it was about has changed.
  void _clearDomainError() {
    if (state.error is! DomainNotInVersion) return;
    state = state.copyWith(status: FlashingStatus.idle, error: null);
  }

  /// Blocks building firmware whose version doesn't have the selected domain:
  /// it would transmit on undefined frequencies. Returns whether it did.
  bool _blockedByDomain() {
    final missing = domainMissingFrom(
      state.selectedVersion,
      state.selectedTarget!,
      state.regulatoryDomain,
    );
    if (missing == null) return false;
    state = state.copyWith(
      status: FlashingStatus.error,
      error: DomainNotInVersion(missing),
    );
    return true;
  }

  Future<void> setBindPhrase(String value) async {
    final error = ValidationUtils.validateBindPhrase(value);
    state = state.copyWith(bindPhrase: value, bindPhraseError: error);
    if (error == null) {
      final settings = ref.read(settingsControllerProvider);
      final activeProfile = settings.profiles.firstWhere(
        (p) => p.id == settings.activeProfileId,
        orElse: () =>
            const FlashingProfile(id: 'default', name: 'Default Profile'),
      );
      final updatedProfile = activeProfile.copyWith(bindPhrase: value);
      await ref
          .read(settingsControllerProvider.notifier)
          .updateActiveProfile(updatedProfile);
      _triggerAutosaveFeedback('bindPhrase');
    }
  }

  Future<void> setWifiSsid(String value) async {
    final error = ValidationUtils.validateSsid(value);
    state = state.copyWith(wifiSsid: value, wifiSsidError: error);
    if (error == null) {
      final settings = ref.read(settingsControllerProvider);
      final activeProfile = settings.profiles.firstWhere(
        (p) => p.id == settings.activeProfileId,
        orElse: () =>
            const FlashingProfile(id: 'default', name: 'Default Profile'),
      );
      final updatedProfile = activeProfile.copyWith(wifiSsid: value);
      await ref
          .read(settingsControllerProvider.notifier)
          .updateActiveProfile(updatedProfile);
      _triggerAutosaveFeedback('wifiSsid');
    }
  }

  Future<void> setWifiPassword(String value) async {
    final error = ValidationUtils.validatePassword(value);
    state = state.copyWith(wifiPassword: value, wifiPasswordError: error);
    if (error == null || value.isEmpty) {
      final settings = ref.read(settingsControllerProvider);
      final activeProfile = settings.profiles.firstWhere(
        (p) => p.id == settings.activeProfileId,
        orElse: () =>
            const FlashingProfile(id: 'default', name: 'Default Profile'),
      );
      final updatedProfile = activeProfile.copyWith(wifiPassword: value);
      await ref
          .read(settingsControllerProvider.notifier)
          .updateActiveProfile(updatedProfile);
      _triggerAutosaveFeedback('wifiPassword');
      if (value.isEmpty) {
        state = state.copyWith(wifiPasswordError: null);
      }
    }
  }

  Future<void> setRegulatoryDomain(int id) async {
    state = state.copyWith(regulatoryDomain: id);
    _clearDomainError();
    final is2G4 = state.selectedTarget?.is2400Mhz ?? true;
    final settings = ref.read(settingsControllerProvider);
    final activeProfile = settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );
    final updatedProfile = is2G4
        ? activeProfile.copyWith(defaultDomain2400: id)
        : activeProfile.copyWith(defaultDomain900: id);
    // Until the pilot picks a dual-band 2.4GHz region, it follows the
    // sub-GHz domain (LBT with EU868/EU433), as it always did.
    state = state.copyWith(region2400: dualBandRegion2400For(updatedProfile));
    await ref
        .read(settingsControllerProvider.notifier)
        .updateActiveProfile(updatedProfile);
  }

  /// Sets a dual-band target's 2.4GHz region and saves it to the profile.
  Future<void> setRegion2400(int region) async {
    state = state.copyWith(region2400: region);
    final settings = ref.read(settingsControllerProvider);
    final activeProfile = settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );
    await ref
        .read(settingsControllerProvider.notifier)
        .updateActiveProfile(
          activeProfile.copyWith(dualBandRegion2400: region),
        );
  }

  /// Sets the domains the connected device reports, so a flash keeps what
  /// the device already runs. Only for this selection: the profile's saved
  /// choices are left alone, and changing a dropdown saves as usual.
  void _prefillDomainsFromDevice(
    RuntimeConfig device,
    TargetDefinition target,
  ) {
    final reported = deviceDomainsFor(device.settings, target);
    if (reported.domain == null && reported.region2400 == null) return;
    state = state.copyWith(
      regulatoryDomain: reported.domain ?? state.regulatoryDomain,
      region2400: reported.region2400 ?? state.region2400,
    );
    _log.info(
      'Domains from the device: ${device.settings.regDomainLow ?? '-'} / '
      '${device.settings.regDomainHigh ?? device.settings.regDomain ?? '-'}',
    );
  }

  Future<void> setWifiOnInterval(int value) async {
    state = state.copyWith(wifiOnInterval: value);
    final settings = ref.read(settingsControllerProvider);
    final activeProfile = settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );
    final updatedProfile = activeProfile.copyWith(wifiOnInterval: value);
    await ref
        .read(settingsControllerProvider.notifier)
        .updateActiveProfile(updatedProfile);
    _triggerAutosaveFeedback('wifiOnInterval');
  }

  void _triggerAutosaveFeedback(String field) {
    state = state.copyWith(autosavingField: field);
    Future.delayed(const Duration(seconds: 1), () {
      if (state.autosavingField == field) {
        state = state.copyWith(autosavingField: null);
      }
    });
  }

  Future<void> downloadFirmware() async {
    if (state.selectedTarget == null || state.selectedVersion == null) {
      state = state.copyWith(
        error: state.selectedTarget == null
            ? const NoTargetSelected()
            : const NoVersionSelected(),
      );
      return;
    }
    if (_blockedByDomain()) return;

    state = state.copyWith(
      status: FlashingStatus.locating,
      progress: 0.0,
      error: null,
    );

    File? tempFile;
    try {
      final version = state.selectedVersion!;
      final cacheService = ref.read(firmwareCacheServiceProvider);
      final firmwareRepo = ref.read(firmwareRepositoryProvider);

      final cachedZip = await cacheService.getZipFile(version);
      final cachedHardwareZip = await cacheService.getHardwareZipFile(version);

      if (cachedZip == null || cachedHardwareZip == null) {
        // Cache missing or incomplete. Fallback to network download.
        state = state.copyWith(status: FlashingStatus.downloading);

        // 1. Unbind process to permit mobile data for Artifactory download
        final connectivity = ref.read(connectivityServiceProvider.notifier);
        await connectivity.unbind();

        // Download both zips concurrently
        final results = await Future.wait([
          firmwareRepo.downloadFirmwareZip(version),
          firmwareRepo.downloadHardwareZip(),
        ]);

        // Save to local storage (results[0] is firmware, results[1] is hardware)
        await cacheService.saveZip(version, results[0]);
        await cacheService.saveHardwareZip(version, results[1]);
      } else {
        _log.info('Using locally cached zip files for offline download');
      }

      final payload = await _buildFinalPayload();

      state = state.copyWith(status: FlashingStatus.building, progress: 0.5);

      final settingsState = ref.read(settingsControllerProvider);
      final activeProfile = settingsState.profiles.firstWhere(
        (p) => p.id == settingsState.activeProfileId,
        orElse: () => const FlashingProfile(id: '', name: ''),
      );

      final profilePart = activeProfile.name.trim().isNotEmpty
          ? '_${activeProfile.name.trim().replaceAll(' ', '_').replaceAll('/', '_').replaceAll('\\', '_')}'
          : '';

      final targetName = state.selectedTarget!.name
          .replaceAll(' ', '_')
          .replaceAll('/', '_') // Sanitize slashes (e.g. 2.4/900)
          .replaceAll('\\', '_');
      final extension = payload.filename.endsWith('.gz') ? '.gz' : '.bin';
      final downloadName = 'ELRS_$targetName${profilePart}_Firmware$extension';

      // Step A (Temp Storage): Save to app's temporary directory
      final tempDir = await getTemporaryDirectory();
      tempFile = File('${tempDir.path}/$downloadName');
      await tempFile.writeAsBytes(payload.bytes);

      // Step B (System Picker): Trigger native 'Save As' dialog
      final result = await FilePicker.saveFile(
        // Controllers have no localisations; Android ignores this title.
        dialogTitle: 'Save Firmware Binary', // l10n-ignore
        fileName: downloadName,
        bytes: payload.bytes,
      );

      // Give native presentation controllers time to settle down
      await Future.delayed(const Duration(milliseconds: 300));

      if (result != null) {
        state = state.copyWith(
          status: FlashingStatus.downloadSuccess,
          progress: 1.0,
        );
        ref
            .read(analyticsServiceProvider)
            .trackEvent('Firmware Downloaded', _flashEventProps());
        debugPrint('Firmware saved successfully to $result');
      } else {
        // User cancelled
        state = state.copyWith(status: FlashingStatus.idle, progress: 0.0);
      }
    } catch (e) {
      final FlashError error = _isOffline(e)
          ? const OfflineMissingFiles(duringFlash: false)
          : DownloadFailed(describeFailure(e));

      state = state.copyWith(
        status: FlashingStatus.error,
        error: error,
        progress: 0.0,
      );
      ref.read(analyticsServiceProvider).trackEvent('Firmware Download Error', {
        ..._flashEventProps(),
        'errorType': error.code,
        'errorCode': failureCode(e),
        'error': describeFailure(e),
      });
    } finally {
      // Step C (Cleanup): Delete temporary file
      if (tempFile != null && await tempFile.exists()) {
        try {
          await tempFile.delete();
        } catch (e) {
          debugPrint('Warning: Failed to cleanup temp file: $e');
        }
      }
      // 2. Re-bind to WiFi to restore local connectivity state
      try {
        await ref.read(connectivityServiceProvider.notifier).ensureBound();
      } catch (e) {
        debugPrint('Warning: Failed to re-bind connectivity: $e');
      }
    }
  }

  Future<({Uint8List bytes, String filename})> _prepareFirmware() async {
    final version = state.selectedVersion!;
    final cacheService = ref.read(firmwareCacheServiceProvider);
    final firmwareRepo = ref.read(firmwareRepositoryProvider);

    final cachedZip = await cacheService.getZipFile(version);
    final cachedHardwareZip = await cacheService.getHardwareZipFile(version);

    FirmwareData firmwareData;

    final target = state.selectedTarget;
    final isLbt =
        target != null &&
        usesLbtBuild(
          target,
          regulatoryDomain: state.regulatoryDomain,
          region2400: state.region2400,
        );

    if (cachedZip != null && cachedHardwareZip != null) {
      _log.info('Building firmware from local cache for version $version');
      state = state.copyWith(status: FlashingStatus.unpacking, progress: 0.1);
      final zipBytes = await cachedZip.readAsBytes();

      firmwareData = await ref
          .read(firmwareRepositoryProvider)
          .extractFirmwareFromZip(
            zipBytes,
            state.selectedTarget!.firmware ??
                state.selectedTarget!.productCode ??
                'unknown',
            isLbt: isLbt,
          );
    } else {
      _log.info(
        'Cache missing or incomplete. Self-healing / downloading from Artifactory...',
      );
      state = state.copyWith(status: FlashingStatus.downloading);
      // Self-heal incomplete legacy caches
      final hasHardware = cachedHardwareZip != null;
      if (!hasHardware) {
        final hardwareBytes = await firmwareRepo.downloadHardwareZip();
        await cacheService.saveHardwareZip(version, hardwareBytes);
      }

      // Download from Artifactory
      firmwareData = await ref
          .read(firmwareRepositoryProvider)
          .downloadFirmware(
            state.selectedTarget!.firmware ??
                state.selectedTarget!.productCode ??
                'unknown',
            state.selectedVersion!,
            onReceiveProgress: (received, total) {
              if (total != -1) {
                final progress = (received / total);
                final overallProgress = (progress * 0.4);
                state = state.copyWith(
                  progress: overallProgress,
                  status: FlashingStatus.downloading,
                );
              }
            },
            isLbt: isLbt,
          );
    }

    state = state.copyWith(status: FlashingStatus.building, progress: 0.33);

    Uint8List finalBytes;

    final targetConfig = state.selectedTarget!.config;
    final isUnified = targetConfig.containsKey('layout_file');

    if (firmwareData.filename.endsWith('.gz')) {
      finalBytes = firmwareData.bytes;
    } else if (isUnified) {
      finalBytes = firmwareData.bytes;
    } else {
      final config = PatchConfiguration(
        bindPhrase: state.bindPhrase,
        wifiSsid: state.wifiSsid,
        wifiPassword: state.wifiPassword,
        regulatoryDomain: state.regulatoryDomain,
        wifiOnInterval: state.wifiOnInterval,
      );

      final patcher = ref.read(firmwarePatcherProvider);
      finalBytes = await patcher.patchFirmware(
        firmwareData.bytes,
        config,
        platform: state.selectedTarget?.platform,
      );
    }

    return (bytes: finalBytes, filename: firmwareData.filename);
  }

  /// Builds the upload for the current selection.
  ///
  /// Always built afresh, never reused: the target, version and options can
  /// all change between flashes (the target follows the connected device),
  /// and a reused payload once sent one receiver's firmware to the next. A
  /// build from the local cache takes well under a second.
  Future<({Uint8List bytes, String filename})> _buildFinalPayload() async {
    _lastImageSize = null;
    final firmware = await _prepareFirmware();
    final finalBytes = firmware.bytes;
    final filename = firmware.filename;

    String? productName;
    String? luaName;
    List<int>? uid;
    Map<String, dynamic>? mergedHardwareLayout;

    final targetConfig = state.selectedTarget!.config;
    final isUnified = targetConfig.containsKey('layout_file');

    if (isUnified) {
      debugPrint('Preparing Target-Aware Build...');
      try {
        final cacheService = ref.read(firmwareCacheServiceProvider);
        final zipFile = await cacheService.getHardwareZipFile(
          state.selectedVersion!,
        );
        if (zipFile == null) throw Exception('Hardware zip not found');

        final zipBytes = await zipFile.readAsBytes();
        final archive = ZipDecoder().decodeBytes(zipBytes);

        mergedHardwareLayout = TargetResolver.resolveLayout(
          state.selectedTarget!,
          archive,
        );

        productName =
            targetConfig['product_name'] as String? ??
            state.selectedTarget!.name;
        luaName = targetConfig['lua_name'] as String? ?? 'ELRS';

        if (state.bindPhrase.isNotEmpty) {
          uid = BindingPhraseUtils.generateUid(state.bindPhrase);
        } else {
          uid = BindingPhraseUtils.generateUid('');
        }
      } catch (e) {
        debugPrint('Warning: Failed to prepare unified build data: $e');
        throw Exception('Failed to prepare Unified Firmware: $e');
      }
    }

    // Determine if we should send a domain (Sub-GHz or Dual-Band)
    int? finalDomain;
    final target = state.selectedTarget;

    final isSubGhzOrDual =
        (target != null && (target.is900Mhz || target.isDualBand)) ||
        (productName != null &&
            (productName.contains('900') ||
                productName.contains('433') ||
                productName.toLowerCase().contains('dual')));

    if (isSubGhzOrDual) {
      finalDomain = state.regulatoryDomain;
    }

    final deviceRepo = ref.read(deviceRepositoryProvider);
    final isTx = state.selectedTarget?.deviceType == 'TX';
    final payload = await deviceRepo.buildFirmwarePayload(
      finalBytes,
      filename,
      productName: productName,
      luaName: luaName,
      uid: uid,
      hardwareLayout: mergedHardwareLayout,
      wifiSsid: state.wifiSsid,
      wifiPassword: state.wifiPassword,
      platform: state.selectedTarget!.platform,
      domain: finalDomain,
      wifiOnInterval: state.wifiOnInterval,
      isTx: isTx,
    );

    _lastImageSize = payload.bytes.length;
    return payload;
  }

  void _onUploadProgress(int sent, int total) {
    if (total <= 0) return;
    if (sent >= total) {
      // All bytes handed off to the device — it now erases/writes flash
      // and reboots before responding, with no progress signal of its own.
      state = state.copyWith(status: FlashingStatus.finalizing);
    } else {
      state = state.copyWith(
        status: FlashingStatus.uploading,
        progress:
            _uploadRangeStart +
            (sent / total) * (_uploadRangeEnd - _uploadRangeStart),
      );
    }
  }

  Future<void> flash({
    bool force = false,
    bool ignoreMissingBindPhrase = false,
  }) async {
    state = state.copyWith(localFirmwareName: null);
    final configState = ref.read(configViewModelProvider);

    // Kind Guard: RX/TX firmware on a Backpack would leave it unusable. A hard
    // block, checked first so it never reaches the target-mismatch prompt.
    final wrongKind = wrongDeviceKindFor(
      expected: DeviceKind.rxTx,
      rxTxConnected: configState.value != null,
      backpack: ref.read(connectedBackpackProvider),
    );
    if (wrongKind != null) {
      state = state.copyWith(status: FlashingStatus.error, error: wrongKind);
      return;
    }

    if (state.selectedTarget == null) {
      state = state.copyWith(error: const NoTargetSelected());
      return;
    }
    if (state.selectedVersion == null) {
      state = state.copyWith(error: const NoVersionSelected());
      return;
    }

    if (!configState.hasValue || configState.value == null) {
      state = state.copyWith(error: const NoDeviceConnected());
      return;
    }
    if (_blockedByDomain()) return;

    // Chip Guard: firmware for a different chip can never boot, and the
    // device rejects it even with `force` ("Wrong Magic Byte"), so block it
    // outright instead of offering Force Flash. Skipped when either chip
    // can't be determined.
    final target = state.selectedTarget!;
    final deviceChip = await _connectedDeviceChip(configState.value!);
    if (!ref.mounted) return;
    final targetChip = chipFamilyOf(target.platform ?? target.firmware);
    if (deviceChip != null && targetChip != null && deviceChip != targetChip) {
      state = state.copyWith(
        status: FlashingStatus.error,
        error: ChipMismatch(deviceChip: deviceChip, targetChip: targetChip),
      );
      return;
    }

    // Flash Guard: Check binding phrase
    if (state.bindPhrase.isEmpty && !ignoreMissingBindPhrase) {
      final persistence = await ref.read(persistenceServiceProvider.future);
      final savedBindPhrase = await persistence.getBindPhrase();

      if (savedBindPhrase.isEmpty) {
        state = state.copyWith(
          status: FlashingStatus.error,
          error: const NoBindPhrase(),
        );
        return;
      } else {
        // Recover from persistence if state was somehow empty but storage has it
        state = state.copyWith(bindPhrase: savedBindPhrase);
      }
    }

    // Pre-flight Target Mismatch Guard
    // Compares at the PRODUCT level, not the platform level.
    // Multiple products share the same unified target (e.g. UNIFIED_ESP8285_2400_RX)
    // so we must compare product_name to catch cross-product mismatches.
    if (!force) {
      final deviceProductName = configState.value!.effectiveProductName;
      final isMismatch = !targetMatchesDevice(
        state.selectedTarget!,
        deviceProductName,
      );

      if (isMismatch) {
        state = state.copyWith(status: FlashingStatus.mismatch);
        return;
      }
    }

    // Address Guard: every device request is sent to the stored address. If
    // it was cleared (e.g. by a WiFi change) while the device still shows as
    // connected, recover it from the connected config rather than sending
    // the upload with no host.
    if (!_ensureDeviceAddress(configState.value!.activeIp)) {
      state = state.copyWith(
        status: FlashingStatus.error,
        error: const DeviceAddressMissing(),
      );
      _trackFlashError(const DeviceAddressMissing(), 'No device address');
      return;
    }

    await _runFlash(
      device: configState.value!,
      force: force,
      isTx: state.selectedTarget?.deviceType == 'TX',
      // Uncached firmware is downloaded over mobile data.
      needsInternet: true,
      buildPayload: _buildFinalPayload,
    );
  }

  /// Uploads the payload [buildPayload] returns to [device], with the wake
  /// lock held and background polling paused, and reports the outcome in
  /// [state]. [needsInternet] frees the connection for mobile data while the
  /// payload is built.
  Future<void> _runFlash({
    required RuntimeConfig device,
    required bool force,
    required bool isTx,
    required bool needsInternet,
    required Future<({Uint8List bytes, String filename})> Function()
    buildPayload,
  }) async {
    _uploadRetries = 0;
    ref.read(analyticsServiceProvider).trackEvent('Flash Started', {
      ..._flashEventProps(),
      'force': force,
    });

    state = state.copyWith(
      status: FlashingStatus.locating,
      progress: 0.0,
      error: null,
    );

    // Keep the screen on while flashing — released unconditionally in finally.
    await ref.read(screenWakelockProvider).enable();

    // Silence UI heartbeat
    ref.read(isFlashingProvider.notifier).setFlashing(true);

    // Give heartbeats a chance to cancel and the ESP to settle
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      final connectivity = ref.read(connectivityServiceProvider.notifier);

      // 1. Unbind process to allow firmware download via mobile data if needed
      if (needsInternet) await connectivity.unbind();

      final payload = await buildPayload();

      state = state.copyWith(
        status: FlashingStatus.uploading,
        progress: _uploadRangeStart,
      );

      // 2. RE-BIND to WiFi interface to ensure the upload reaches 10.0.0.1
      await connectivity.bindToWiFi();

      // 3. Upload
      if (!_ensureDeviceAddress(device.activeIp)) {
        throw const _DeviceAddressLost();
      }
      final deviceRepo = ref.read(deviceRepositoryProvider);

      try {
        await deviceRepo.flashFirmware(
          payload.bytes,
          payload.filename,
          isTx: isTx,
          force: force,
          onSendProgress: _onUploadProgress,
          onUploadRetry: () => _uploadRetries++,
        );
      } catch (e) {
        // A device that still reports a mismatch despite the force arg has
        // the image freshly buffered, so commit it via /forceupdate now.
        if (!force || !e.toString().contains('mismatch')) rethrow;
        _log.info('Device reported mismatch on forced upload, confirming...');
        await deviceRepo.confirmForceUpdate();
      }

      ref.read(isFlashingProvider.notifier).setFlashing(false);
      state = state.copyWith(status: FlashingStatus.success, progress: 1.0);
      ref.read(analyticsServiceProvider).trackEvent('Firmware Flashed', {
        ..._flashEventProps(),
        'force': force,
        'uploadRetries': _uploadRetries,
      });
    } catch (e) {
      final isMismatch = e.toString().contains('mismatch');

      // Keep the flashing lock active on mismatch to block background polling from clearing the upload
      if (!isMismatch) {
        ref.read(isFlashingProvider.notifier).setFlashing(false);
      }

      // A refused connection once uploading has started is the device, not
      // a missing internet route for fetching uncached files.
      final failedBeforeUpload =
          state.status != FlashingStatus.uploading &&
          state.status != FlashingStatus.finalizing;

      final detail = describeFailure(e);
      final FlashError? error = isMismatch
          ? null
          : e is _DeviceAddressLost
          ? const DeviceAddressMissing()
          : e is FirmwareImageException
          ? InvalidFirmwareImage(detail)
          : e is FlashUnconfirmedException
          ? FlashUnconfirmed(e.cause)
          : e is UploadInterruptedException
          ? UploadInterrupted(e.cause)
          : needsInternet && failedBeforeUpload && _isOffline(e)
          ? const OfflineMissingFiles(duringFlash: true)
          : switch (failureCode(e)) {
              'no_host' => const DeviceAddressMissing(),
              'wrong_magic_byte' => ImageRejectedByDevice(detail),
              'not_enough_space' => ImageTooLargeForDevice(detail),
              _ => FlashFailed(detail),
            };

      state = state.copyWith(
        status: isMismatch ? FlashingStatus.mismatch : FlashingStatus.error,
        error: error,
        progress: 0.0,
      );
      _trackFlashError(
        error,
        detail,
        errorCode: failureCode(e),
        force: force,
        imageSize: _lastImageSize,
      );
    } finally {
      // Restore connectivity binding and release wake lock.
      await ref.read(connectivityServiceProvider.notifier).ensureBound();
      await ref.read(screenWakelockProvider).disable();
    }
  }

  /// Lets the pilot pick a firmware file they built themselves, and checks
  /// it. Returns null when they cancel or the file can't be flashed; the
  /// reason is then in [state]. Expert Mode only.
  Future<LocalFirmware?> pickLocalFirmware() async {
    final PickedFirmwareFile? picked;
    try {
      picked = await ref.read(localFirmwareSourceProvider).pick();
    } on LocalFirmwareException catch (e) {
      _rejectLocalFirmware(e);
      return null;
    } catch (e) {
      _log.warning('Could not read the picked firmware file: $e');
      state = state.copyWith(
        status: FlashingStatus.error,
        error: LocalFirmwareUnreadable(describeFailure(e)),
        progress: 0.0,
      );
      return null;
    }
    if (picked == null) return null;

    try {
      final firmware = inspectLocalFirmware(picked.bytes, picked.name);
      _localFirmware = firmware;
      return firmware;
    } on LocalFirmwareException catch (e) {
      _rejectLocalFirmware(e);
      return null;
    }
  }

  /// Flashes the file [pickLocalFirmware] returned, exactly as it is: no
  /// binding phrase, Wi-Fi or hardware settings are written into it.
  ///
  /// The target selection plays no part. The device's own target check
  /// still applies, and a mismatch is offered as Force Flash like any other.
  Future<void> flashLocalFirmware({bool force = false}) async {
    final firmware = _localFirmware;
    if (firmware == null) return;
    state = state.copyWith(localFirmwareName: firmware.name, error: null);

    final configState = ref.read(configViewModelProvider);
    final wrongKind = wrongDeviceKindFor(
      expected: DeviceKind.rxTx,
      rxTxConnected: configState.value != null,
      backpack: ref.read(connectedBackpackProvider),
    );
    if (wrongKind != null) {
      state = state.copyWith(status: FlashingStatus.error, error: wrongKind);
      return;
    }
    final device = configState.value;
    if (device == null) {
      state = state.copyWith(error: const NoDeviceConnected());
      return;
    }

    final deviceChip = await _connectedDeviceChip(device);
    if (!ref.mounted) return;
    final ({Uint8List bytes, String filename}) payload;
    try {
      payload = localFirmwareUpload(firmware, deviceChip: deviceChip);
    } on LocalFirmwareException catch (e) {
      _rejectLocalFirmware(e);
      return;
    }

    if (!_ensureDeviceAddress(device.activeIp)) {
      state = state.copyWith(
        status: FlashingStatus.error,
        error: const DeviceAddressMissing(),
      );
      _trackFlashError(const DeviceAddressMissing(), 'No device address');
      return;
    }

    _lastImageSize = payload.bytes.length;
    await _runFlash(
      device: device,
      force: force,
      isTx: false,
      needsInternet: false,
      buildPayload: () async => payload,
    );
  }

  void _rejectLocalFirmware(LocalFirmwareException e) {
    final error = LocalFirmwareRejected.from(e);
    state = state.copyWith(
      status: FlashingStatus.error,
      error: error,
      progress: 0.0,
    );
    ref.read(analyticsServiceProvider).trackEvent('Local Firmware Rejected', {
      'problem': e.problem.name,
      'imageChip': e.imageChip ?? 'Unknown',
      'deviceChip': e.deviceChip ?? 'Unknown',
    });
  }

  /// Makes sure the stored device address is set before a device request,
  /// restoring it from [connectedIp] (the address the connected config was
  /// read from) if it was cleared. Returns false when there is no address.
  bool _ensureDeviceAddress(String? connectedIp) {
    if (ref.read(targetIpProvider) case final ip? when ip.isNotEmpty) {
      return true;
    }
    if (connectedIp == null || connectedIp.isEmpty) return false;
    _log.warning('Device address was cleared; restoring $connectedIp.');
    ref.read(targetIpProvider.notifier).updateIp(connectedIp);
    return true;
  }

  /// The connected device's chip family; see [deviceChipFamily]. Without the
  /// target catalog only a chip named in the target name is known.
  Future<String?> _connectedDeviceChip(RuntimeConfig device) async {
    var targets = const <TargetDefinition>[];
    try {
      targets = await ref.read(targetsProvider.future);
    } catch (e) {
      _log.warning('Target catalog unavailable for the chip check: $e');
    }
    return deviceChipFamily(
      targets,
      deviceTarget: device.effectiveTarget,
      deviceProductName: device.effectiveProductName,
    );
  }

  /// Properties every flash event carries, so the dashboard can attribute
  /// attempts, successes and errors to the target without guessing.
  Map<String, Object> _flashEventProps() {
    if (state.localFirmwareName != null) {
      return {
        'target': 'Local file',
        'version': 'Local file',
        'platform': _localFirmware?.chip ?? 'Unknown',
        'isTx': false,
        'source': 'local',
      };
    }
    final target = state.selectedTarget;
    return {
      'source': 'catalog',
      'target': target?.name ?? 'Unknown',
      'version': state.selectedVersion ?? 'Unknown',
      'platform': target?.platform ?? 'Unknown',
      'isTx': target?.deviceType == 'TX',
    };
  }

  void _trackFlashError(
    FlashError? error,
    String detail, {
    String? errorCode,
    bool force = false,
    int? imageSize,
  }) {
    ref.read(analyticsServiceProvider).trackEvent('Firmware Flash Error', {
      ..._flashEventProps(),
      'errorType': error?.code ?? 'target_mismatch',
      'errorCode': errorCode ?? error?.code ?? 'target_mismatch',
      'error': detail,
      'force': force,
      'imageSize': ?imageSize,
      'uploadRetries': _uploadRetries,
    });
  }

  /// Whether [e] looks like the phone had no route to the internet, e.g.
  /// because it is joined to the device's hotspot.
  static bool _isOffline(Object e) {
    final errStr = e.toString().toLowerCase();
    return errStr.contains('connection error') ||
        errStr.contains('connection refused') ||
        errStr.contains('failed host lookup');
  }

  void resetStatus() {
    ref.read(isFlashingProvider.notifier).setFlashing(false);
    state = state.copyWith(
      status: FlashingStatus.idle,
      error: null,
      progress: 0.0,
    );
  }

  /// Re-runs the flash with the device's target check bypassed.
  ///
  /// The mismatch dialog is usually raised by the pre-flight check in
  /// [flash], before anything has been uploaded, so there is nothing in the
  /// device's OTA buffer to confirm — the image must be sent again with the
  /// `force` arg. The bind-phrase guard was already passed on the first
  /// attempt.
  ///
  /// After a local file flash, the same file is sent again.
  Future<void> forceUpdate() => state.localFirmwareName != null
      ? flashLocalFirmware(force: true)
      : flash(force: true, ignoreMissingBindPhrase: true);
}

/// The device address was lost between the pre-flight check and the upload.
class _DeviceAddressLost implements Exception {
  const _DeviceAddressLost();

  @override
  String toString() => 'No device address';
}
