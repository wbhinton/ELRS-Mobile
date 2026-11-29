import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../config/presentation/config_view_model.dart';
import '../../config/state/connected_backpack_provider.dart';
import '../../flashing/domain/device_kind_guard.dart';
import '../../flashing/domain/flash_error.dart';
import '../application/backpack_flash_guards.dart';
import 'backpack_flash_controller.dart';
import 'backpack_flash_error_text.dart';
import 'backpack_flash_status_text.dart';
import 'widgets/backpack_connect_sheet.dart';
import 'widgets/backpack_options_card.dart';
import 'widgets/backpack_target_card.dart';

/// The Backpack half of the flashing screen: type, vendor and product, the
/// profile options, then status, FLASH and the connect help.
class BackpackFlashForm extends HookConsumerWidget {
  const BackpackFlashForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(backpackFlashControllerProvider.notifier);
    final state = ref.watch(backpackFlashControllerProvider);
    final backpack = ref.watch(connectedBackpackProvider);
    final rxTxConnected = ref.watch(configViewModelProvider).value != null;

    ref.listen(backpackFlashControllerProvider.select((s) => s.catalog), (
      previous,
      next,
    ) {
      if (next.isNotEmpty) controller.autoSelectFromConnectedBackpack();
    });

    ref.listen(backpackFlashControllerProvider, (previous, next) {
      if (previous?.status == next.status) return;
      switch (next.status) {
        case BackpackFlashStatus.awaitingConfirmation:
          final check = next.pendingCheck;
          if (check != null) _showCheckDialog(context, ref, l10n, check);
        case BackpackFlashStatus.error when next.error is NoBindPhrase:
          _showNoBindPhraseDialog(context, ref, l10n);
        case BackpackFlashStatus.success:
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(l10n.flashSuccessSnackbar)));
        default:
      }
    });

    final busy = state.status.isInProgress;
    final wrongKind = wrongDeviceKindFor(
      expected: state.selectedKind,
      rxTxConnected: rxTxConnected,
      backpack: backpack,
    );
    final isConnected = backpack != null;

    // Amber when the outcome is unknown rather than a definite failure.
    final shownError = wrongKind ?? state.error;
    final showError =
        shownError != null &&
        shownError is! NoBindPhrase &&
        state.status != BackpackFlashStatus.awaitingConfirmation;
    final errorColor = shownError is FlashUnconfirmed
        ? Colors.orange
        : Colors.red;

    final canFlash = isConnected && wrongKind == null && !busy;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BackpackTargetCard(enabled: !busy),
        const SizedBox(height: 16),
        BackpackOptionsCard(enabled: !busy),
        const SizedBox(height: 24),

        if (showError)
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Column(
              children: [
                Text(
                  shownError.backpackMessage(l10n),
                  style: TextStyle(color: errorColor),
                  textAlign: TextAlign.center,
                ),
                if (shownError.detail != null) ...[
                  const SizedBox(height: 4),
                  SelectableText(
                    shownError.detail!,
                    style: TextStyle(color: errorColor.shade200, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),

        if (state.status == BackpackFlashStatus.success)
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              l10n.flashSuccessMessage,
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),

        if (busy)
          Column(
            children: [
              LinearProgressIndicator(
                // The device reports nothing while it writes, so finalizing is
                // indeterminate rather than a stalled bar.
                value: state.status == BackpackFlashStatus.finalizing
                    ? null
                    : state.progress,
                minHeight: 6,
                color: const Color(0xFF00E5FF),
                backgroundColor: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 8),
              Text(state.status.phaseLabel(l10n).toUpperCase()),
              const SizedBox(height: 16),
            ],
          ),

        ElevatedButton(
          onPressed: canFlash
              ? () => state.status == BackpackFlashStatus.success
                    ? controller.resetStatus()
                    : controller.flash()
              : null,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 20),
            backgroundColor: state.status == BackpackFlashStatus.success
                ? Colors.green
                : null,
          ),
          child: Text(
            (!isConnected && wrongKind == null
                    ? l10n.waitingForDeviceLabel
                    : state.status == BackpackFlashStatus.success
                    ? l10n.doneLabel
                    : l10n.flashingButtonLabel)
                .toUpperCase(),
          ),
        ),

        if (!isConnected &&
            backpackConnectSteps(state.selectedKind, l10n) != null)
          Align(
            alignment: Alignment.center,
            child: TextButton.icon(
              onPressed: () =>
                  showBackpackConnectSheet(context, state.selectedKind),
              icon: const Icon(Icons.help_outline),
              label: Text(l10n.backpackConnectHelpLink),
            ),
          ),
      ],
    );
  }
}

/// Names the target the Backpack runs and the product selected; a device that
/// only said "mismatch" has no target to name.
String backpackTargetMismatchText(AppLocalizations l10n, TargetMismatch check) {
  final deviceTarget = check.deviceTarget;
  return deviceTarget == null
      ? l10n.backpackTargetMismatchUnknownDeviceMessage(check.selectedProduct)
      : l10n.backpackTargetMismatchMessage(deviceTarget, check.selectedProduct);
}

void _showCheckDialog(
  BuildContext context,
  WidgetRef ref,
  AppLocalizations l10n,
  BackpackPendingCheck check,
) {
  final controller = ref.read(backpackFlashControllerProvider.notifier);
  final (title, message, confirmLabel, confirm) = switch (check) {
    TargetMismatch() => (
      l10n.targetMismatchTitle,
      backpackTargetMismatchText(l10n, check),
      l10n.forceFlashLabel,
      controller.forceFlash,
    ),
    TargetUnverified(:final reportedTarget) => (
      l10n.targetUnverifiedTitle,
      reportedTarget == null
          ? l10n.targetUnverifiedMessage
          : l10n.backpackTargetUnrecognisedMessage(
              reportedTarget,
              check.selectedProduct,
            ),
      l10n.flashAnywayLabel,
      controller.confirmUnverifiedTarget,
    ),
  };

  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => AlertDialog(
      title: Text(title, style: const TextStyle(color: Colors.orange)),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            controller.resetStatus();
          },
          child: Text(l10n.cancelLabel.toUpperCase()),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          onPressed: () {
            Navigator.pop(dialogContext);
            confirm();
          },
          child: Text(confirmLabel.toUpperCase()),
        ),
      ],
    ),
  );
}

void _showNoBindPhraseDialog(
  BuildContext context,
  WidgetRef ref,
  AppLocalizations l10n,
) {
  final controller = ref.read(backpackFlashControllerProvider.notifier);
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.noBindPhraseTitle),
      content: Text(l10n.noBindPhraseMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: Text(l10n.cancelLabel.toUpperCase()),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(dialogContext);
            controller.flash(ignoreMissingBindPhrase: true);
          },
          child: Text(l10n.proceedLabel.toUpperCase()),
        ),
      ],
    ),
  );
}
