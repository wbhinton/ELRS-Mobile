import '../../config/domain/device_identity.dart';
import '../../flashing/domain/device_kind_guard.dart';
import '../../flashing/domain/flash_error.dart';
import '../../flashing/utils/chip_family.dart';
import '../data/backpack_catalog.dart';
import '../domain/backpack_target.dart';

/// How the selected target was checked against the connected Backpack, for
/// analytics.
enum BackpackTargetCheck {
  matched,
  unverified,
  forced;

  String get code => name;
}

/// A check the pilot has to confirm before the flash goes ahead.
sealed class BackpackPendingCheck {
  const BackpackPendingCheck({
    required this.selectedFirmware,
    required this.selectedProduct,
  });

  /// `firmware` of the selected catalog entry.
  final String selectedFirmware;
  final String selectedProduct;
}

/// The Backpack reports a different firmware target than the selected one.
/// [reportedByDevice] is true when the device itself refused the upload with
/// `mismatch` rather than the app noticing before sending anything.
final class TargetMismatch extends BackpackPendingCheck {
  const TargetMismatch({
    required this.deviceTarget,
    required super.selectedFirmware,
    required super.selectedProduct,
    this.reportedByDevice = false,
  });

  /// The target the Backpack reported; `null` when only the device's reply
  /// said it did not match.
  final String? deviceTarget;
  final bool reportedByDevice;
}

/// The selection cannot be verified against the Backpack: it reported no
/// target, or one that no product in the catalog uses ([reportedTarget]).
/// Factory-installed firmware often reports a vendor name of its own (a
/// RadioMaster Pocket's stock Backpack reports `DUPLETX_TX_BACKPACK`), so an
/// unrecognised name says nothing about whether the selection is right.
final class TargetUnverified extends BackpackPendingCheck {
  const TargetUnverified({
    required super.selectedFirmware,
    required super.selectedProduct,
    this.reportedTarget,
  });

  /// The target name the Backpack reported, when it reported one the catalog
  /// doesn't know.
  final String? reportedTarget;
}

sealed class BackpackPreflight {
  const BackpackPreflight();
}

/// Nothing stands in the way. [targetCheck] says how the target was cleared.
final class PreflightPass extends BackpackPreflight {
  const PreflightPass(this.targetCheck);
  final BackpackTargetCheck targetCheck;
}

/// Stop with [error]. [NoBindPhrase] is the one a pilot may override; every
/// other error is final.
final class PreflightBlocked extends BackpackPreflight {
  const PreflightBlocked(this.error);
  final FlashError error;
}

/// Ask the pilot to confirm [check].
final class PreflightConfirm extends BackpackPreflight {
  const PreflightConfirm(this.check);
  final BackpackPendingCheck check;
}

/// Decides whether a Backpack flash may start. The first matching rule wins:
///
/// 1. no target or version selected;
/// 2. the connected device is the wrong kind (hard block);
/// 3. no Backpack connected;
/// 4. chip family differs (hard block);
/// 5. the release is not cached;
/// 6. no bind phrase and not acknowledged;
/// 7. unless [force] or [targetConfirmed]: device target unknown or different.
///
/// The target is compared by catalog `firmware`, not by product name: several
/// products share one firmware, and one firmware is what the device checks.
BackpackPreflight evaluateBackpackPreflight({
  required DeviceKind selectedKind,
  required BackpackTarget? target,
  required String? version,
  required BackpackIdentity? backpack,
  required bool rxTxConnected,
  required Iterable<BackpackTarget> catalog,
  required bool isCached,
  required String bindPhrase,
  bool ignoreMissingBindPhrase = false,
  bool force = false,
  bool targetConfirmed = false,
}) {
  if (target == null) return const PreflightBlocked(NoTargetSelected());
  if (version == null) return const PreflightBlocked(NoVersionSelected());

  final wrongKind = wrongDeviceKindFor(
    expected: selectedKind,
    rxTxConnected: rxTxConnected,
    backpack: backpack,
  );
  if (wrongKind != null) return PreflightBlocked(wrongKind);

  if (backpack == null) return const PreflightBlocked(NoDeviceConnected());

  final deviceTarget = backpack.target;
  final resolvedChip = deviceTarget == null
      ? null
      : resolveBackpackChip(deviceTarget, catalog: catalog);
  final deviceChip = resolvedChip == null
      ? null
      : chipFamilyOf(resolvedChip) ?? resolvedChip;
  final targetChip = chipFamilyOf(target.platform) ?? target.platform;
  if (deviceChip != null && deviceChip != targetChip) {
    return PreflightBlocked(
      ChipMismatch(deviceChip: deviceChip, targetChip: targetChip),
    );
  }

  if (!isCached) {
    return const PreflightBlocked(OfflineMissingFiles(duringFlash: true));
  }

  if (bindPhrase.isEmpty && !ignoreMissingBindPhrase) {
    return const PreflightBlocked(NoBindPhrase());
  }

  if (force) return const PreflightPass(BackpackTargetCheck.forced);

  final matches =
      deviceTarget != null &&
      deviceTarget.toLowerCase() == target.firmware.toLowerCase();
  if (matches) return const PreflightPass(BackpackTargetCheck.matched);
  if (targetConfirmed) {
    return const PreflightPass(BackpackTargetCheck.unverified);
  }

  // Only a target some catalog product uses can contradict the selection.
  final recognised =
      deviceTarget != null &&
      catalog.any(
        (t) => t.firmware.toLowerCase() == deviceTarget.toLowerCase(),
      );
  return PreflightConfirm(
    !recognised
        ? TargetUnverified(
            selectedFirmware: target.firmware,
            selectedProduct: target.productName,
            reportedTarget: deviceTarget,
          )
        : TargetMismatch(
            deviceTarget: deviceTarget,
            selectedFirmware: target.firmware,
            selectedProduct: target.productName,
          ),
  );
}
