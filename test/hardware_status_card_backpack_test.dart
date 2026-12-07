import 'dart:async';

import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/config/state/connected_backpack_provider.dart';
import 'package:elrs_mobile/src/features/dashboard/presentation/backpack_identity_line.dart';
import 'package:elrs_mobile/src/features/dashboard/presentation/widgets/hardware_status_card.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

BackpackIdentity _identity({
  DeviceKind? kind = DeviceKind.txBackpack,
  String? target = 'ESP_Backpack',
  String? version = '1.5.6',
}) => BackpackIdentity(
  ip: '10.0.0.1',
  kind: kind,
  target: target,
  version: version,
  productName: 'RadioMaster Nomad TX',
  source: DeviceIdentitySource.mdns,
);

class _NoRxTx extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;
}

class _RxTx extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => RuntimeConfig.fromJson({
    'product_name': 'Test RX',
    'target': 'Unified_ESP32_2400_RX',
    'version': '3.4.0',
  });
}

class _Loading extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => Completer<RuntimeConfig?>().future;
}

class _FakeBackpack extends ConnectedBackpack {
  _FakeBackpack(this._identity);
  final BackpackIdentity? _identity;

  @override
  BackpackIdentity? build() => _identity;
}

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  group('backpackIdentityLine', () {
    test('joins kind, chip and version', () {
      expect(
        backpackIdentityLine(_identity(), l10n),
        'TX Backpack · ESP8285 · v1.5.6',
      );
    });

    test('an unreported kind reads as a plain Backpack', () {
      expect(
        backpackIdentityLine(_identity(kind: null), l10n),
        'Backpack · ESP8285 · v1.5.6',
      );
    });

    test('an unknown chip or version is omitted with its separator', () {
      expect(
        backpackIdentityLine(_identity(target: null), l10n),
        'TX Backpack · v1.5.6',
      );
      expect(
        backpackIdentityLine(_identity(target: 'Custom'), l10n),
        'TX Backpack · v1.5.6',
      );
      expect(
        backpackIdentityLine(_identity(version: null), l10n),
        'TX Backpack · ESP8285',
      );
      expect(
        backpackIdentityLine(_identity(target: null, version: null), l10n),
        'TX Backpack',
      );
    });

    test('a version already prefixed with v is not doubled', () {
      expect(
        backpackIdentityLine(_identity(version: 'v1.5.6'), l10n),
        'TX Backpack · ESP8285 · v1.5.6',
      );
    });
  });

  group('HardwareStatusCard', () {
    Future<void> pump(
      WidgetTester tester, {
      required ConfigViewModel Function() config,
      BackpackIdentity? backpack,
      Locale? locale,
    }) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            configViewModelProvider.overrideWith(config),
            connectedBackpackProvider.overrideWith(
              () => _FakeBackpack(backpack),
            ),
          ],
          child: MaterialApp(
            locale: locale,
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(body: HardwareStatusCard()),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
    }

    testWidgets('shows the Backpack identity and IP without RX/TX extras', (
      tester,
    ) async {
      await pump(tester, config: _NoRxTx.new, backpack: _identity());

      expect(find.text('TX Backpack · ESP8285 · v1.5.6'), findsOneWidget);
      expect(find.text('Connected: 10.0.0.1'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      expect(find.byIcon(Icons.code), findsNothing);
      expect(find.byIcon(Icons.track_changes), findsNothing);
      expect(find.text(l10n.matchedLabel), findsNothing);
      expect(find.text(l10n.mismatchLabel), findsNothing);
      expect(find.text('RadioMaster Nomad TX'), findsNothing);
      expect(find.text(l10n.noDeviceFoundLabel), findsNothing);
    });

    testWidgets('an RX/TX device wins over a Backpack', (tester) async {
      await pump(tester, config: _RxTx.new, backpack: _identity());

      expect(find.text('Test RX'), findsOneWidget);
      expect(find.byIcon(Icons.code), findsOneWidget);
      expect(find.text('TX Backpack · ESP8285 · v1.5.6'), findsNothing);
    });

    testWidgets('searching wins over a Backpack while config loads', (
      tester,
    ) async {
      await pump(tester, config: _Loading.new, backpack: _identity());

      expect(find.byIcon(Icons.wifi), findsOneWidget);
      expect(find.text('TX Backpack · ESP8285 · v1.5.6'), findsNothing);
    });

    testWidgets('shows not found with neither device', (tester) async {
      await pump(tester, config: _NoRxTx.new);

      expect(find.text(l10n.noDeviceFoundLabel), findsOneWidget);
    });

    // Regression: the manual IP dialog's keypad used the SDK TextField, whose
    // MaterialLocalizations lookup is null under the material_ui MaterialApp.
    for (final locale in const [Locale('en'), Locale('de')]) {
      testWidgets('opens the manual IP dialog (${locale.languageCode})', (
        tester,
      ) async {
        await pump(tester, config: _NoRxTx.new, locale: locale);

        await tester.tap(find.byIcon(Icons.settings));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(AlertDialog), findsOneWidget);
        expect(find.byType(TextFormField), findsOneWidget);

        await tester.tap(find.text('1'));
        await tester.pump();
        expect(find.widgetWithText(TextFormField, '1'), findsOneWidget);
      });
    }
  });
}
