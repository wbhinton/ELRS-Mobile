import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_target.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/widgets/backpack_connect_sheet.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:elrs_mobile/src/localization/app_localizations_en.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

final _l10n = AppLocalizationsEn();

void main() {
  test('every kind the app can flash has connect steps', () {
    for (final kind in kEnabledBackpackKinds) {
      expect(
        backpackConnectSteps(kind, _l10n),
        isNotNull,
        reason: '$kind is enabled but has no connect steps',
      );
    }
  });

  test('kinds the app cannot flash have no steps', () {
    for (final kind in DeviceKind.values) {
      if (kEnabledBackpackKinds.contains(kind)) continue;
      expect(backpackConnectSteps(kind, _l10n), isNull, reason: '$kind');
    }
  });

  test('TX Backpack steps name the hotspot and warn off the TX one', () {
    final steps = backpackConnectSteps(DeviceKind.txBackpack, _l10n)!;
    expect(steps, hasLength(4));
    expect(steps[2], contains('ExpressLRS TX Backpack'));
    expect(steps[2], contains('expresslrs'));
  });

  test('VRx Backpack steps name the VRx hotspot and Lua command', () {
    final steps = backpackConnectSteps(DeviceKind.vrxBackpack, _l10n)!;
    expect(steps, hasLength(4));
    expect(steps[1], contains('Enable VRx WiFi'));
    expect(steps[2], contains('ExpressLRS VRx Backpack'));
    expect(steps[2], contains('expresslrs'));
  });

  test('Timer and AAT steps name their hotspots and how to start WiFi', () {
    final timer = backpackConnectSteps(DeviceKind.timerBackpack, _l10n)!;
    expect(timer, hasLength(4));
    expect(timer[1], contains('Start Backpack WiFi'));
    expect(timer[2], contains('ExpressLRS Timer Backpack'));
    final aat = backpackConnectSteps(DeviceKind.aatBackpack, _l10n)!;
    expect(aat, hasLength(4));
    expect(aat[1], contains('button'));
    expect(aat[2], contains('ExpressLRS AAT Backpack'));
  });

  testWidgets('the sheet shows its title and numbered steps', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: BackpackConnectSheet(kind: DeviceKind.txBackpack),
        ),
      ),
    );

    expect(
      find.text(_l10n.backpackConnectTitle('TX Backpack')),
      findsOneWidget,
    );
    for (final step in backpackConnectSteps(DeviceKind.txBackpack, _l10n)!) {
      expect(find.text(step), findsOneWidget);
    }
    expect(find.text('1'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
  });
}
