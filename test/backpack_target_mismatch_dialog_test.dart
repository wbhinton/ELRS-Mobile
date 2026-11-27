import 'dart:async';

import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/features/backpack/application/backpack_flash_guards.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_flash_controller.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_flash_form.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeBackpackFlash extends BackpackFlashController {
  @override
  BackpackFlashState build() => const BackpackFlashState();

  void awaitConfirmation(BackpackPendingCheck check) {
    state = state.copyWith(
      status: BackpackFlashStatus.awaitingConfirmation,
      pendingCheck: check,
    );
  }
}

class _NoRxTx extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;
}

class _Settings extends SettingsController {
  @override
  SettingsState build() => const SettingsState();
}

void main() {
  Future<_FakeBackpackFlash> pumpForm(WidgetTester tester) async {
    final fake = _FakeBackpackFlash();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          backpackFlashControllerProvider.overrideWith(() => fake),
          configViewModelProvider.overrideWith(_NoRxTx.new),
          settingsControllerProvider.overrideWith(_Settings.new),
        ],
        child: const MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(child: BackpackFlashForm()),
          ),
        ),
      ),
    );
    return fake;
  }

  testWidgets('the mismatch dialog names the device target and the selection', (
    tester,
  ) async {
    final fake = await pumpForm(tester);

    fake.awaitConfirmation(
      const TargetMismatch(
        deviceTarget: 'ESP_TX_Backpack',
        selectedFirmware: 'C3_TX_Backpack',
        selectedProduct: 'RadioMaster C3 Backpack',
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.textContaining('ESP_TX_Backpack'), findsOneWidget);
    expect(find.textContaining('RadioMaster C3 Backpack'), findsOneWidget);
  });

  testWidgets('a device-reported mismatch with no target still names the '
      'selection', (tester) async {
    final fake = await pumpForm(tester);

    fake.awaitConfirmation(
      const TargetMismatch(
        deviceTarget: null,
        selectedFirmware: 'C3_TX_Backpack',
        selectedProduct: 'RadioMaster C3 Backpack',
        reportedByDevice: true,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.textContaining('RadioMaster C3 Backpack'), findsOneWidget);
    expect(find.textContaining('null'), findsNothing);
  });
}
