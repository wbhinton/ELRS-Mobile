import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../backpack/presentation/backpack_flash_controller.dart';
import '../../../backpack/presentation/backpack_flash_status_text.dart';
import '../../domain/flash_mode.dart';
import '../../state/flash_mode_controller.dart';
import '../flashing_controller.dart';

const _rxTxInProgress = {
  FlashingStatus.locating,
  FlashingStatus.unpacking,
  FlashingStatus.downloading,
  FlashingStatus.building,
  FlashingStatus.uploading,
  FlashingStatus.finalizing,
};

/// RX/TX | Backpack switch at the top of the flashing screen. Disabled while
/// either flow is mid-flash, so the form being flashed cannot be swapped out.
class FlashModeSelector extends ConsumerWidget {
  const FlashModeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final mode = ref.watch(flashModeControllerProvider);
    final busy =
        _rxTxInProgress.contains(
          ref.watch(flashingControllerProvider.select((s) => s.status)),
        ) ||
        ref.watch(
          backpackFlashControllerProvider.select((s) => s.status.isInProgress),
        );

    return SegmentedButton<FlashMode>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(value: FlashMode.rxTx, label: Text(l10n.flashModeRxTx)),
        ButtonSegment(
          value: FlashMode.backpack,
          label: Text(l10n.flashModeBackpack),
        ),
      ],
      selected: {mode},
      onSelectionChanged: busy
          ? null
          : (selection) => ref
                .read(flashModeControllerProvider.notifier)
                .select(selection.single),
    );
  }
}
