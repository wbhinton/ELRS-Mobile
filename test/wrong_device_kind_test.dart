import 'dart:async';

import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/config/state/connected_backpack_provider.dart';
import 'package:elrs_mobile/src/features/flashing/domain/device_kind_guard.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flash_error_text.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flashing_controller.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

BackpackIdentity _backpack(DeviceKind? kind) => BackpackIdentity(
  ip: '10.0.0.1',
  kind: kind,
  source: DeviceIdentitySource.http,
);

class _NoRxTx extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;
}

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  group('wrongDeviceKindFor', () {
    test('RX/TX firmware is blocked by any Backpack, typed or not', () {
      for (final kind in [
        DeviceKind.txBackpack,
        DeviceKind.vrxBackpack,
        null,
      ]) {
        final block = wrongDeviceKindFor(
          expected: DeviceKind.rxTx,
          rxTxConnected: false,
          backpack: _backpack(kind),
        );
        expect(block?.expected, DeviceKind.rxTx);
        expect(block?.found, kind);
      }
    });

    test('Backpack firmware is blocked by a connected RX/TX', () {
      final block = wrongDeviceKindFor(
        expected: DeviceKind.txBackpack,
        rxTxConnected: true,
      );
      expect(block?.expected, DeviceKind.txBackpack);
      expect(block?.found, DeviceKind.rxTx);
    });

    test('a different known Backpack kind is blocked', () {
      final block = wrongDeviceKindFor(
        expected: DeviceKind.txBackpack,
        rxTxConnected: false,
        backpack: _backpack(DeviceKind.vrxBackpack),
      );
      expect(block?.found, DeviceKind.vrxBackpack);
    });

    test('matching kinds, untyped Backpacks and no device pass', () {
      expect(
        wrongDeviceKindFor(
          expected: DeviceKind.txBackpack,
          rxTxConnected: false,
          backpack: _backpack(DeviceKind.txBackpack),
        ),
        isNull,
      );
      expect(
        wrongDeviceKindFor(
          expected: DeviceKind.txBackpack,
          rxTxConnected: false,
          backpack: _backpack(null),
        ),
        isNull,
      );
      expect(
        wrongDeviceKindFor(expected: DeviceKind.rxTx, rxTxConnected: true),
        isNull,
      );
      expect(
        wrongDeviceKindFor(expected: DeviceKind.rxTx, rxTxConnected: false),
        isNull,
      );
    });
  });

  group('WrongDeviceKind message', () {
    test('code is stable for analytics', () {
      expect(
        const WrongDeviceKind(expected: DeviceKind.rxTx).code,
        'wrong_device_kind',
      );
    });

    test('Backpack firmware on an RX/TX explains the separate chip', () {
      const error = WrongDeviceKind(
        expected: DeviceKind.txBackpack,
        found: DeviceKind.rxTx,
      );
      expect(error.message(l10n), l10n.flashErrorBackpackFirmwareOnRxTx);
      expect(error.message(l10n), contains('not a Backpack'));
    });

    test('RX/TX firmware on a Backpack names the Backpack type', () {
      const typed = WrongDeviceKind(
        expected: DeviceKind.rxTx,
        found: DeviceKind.txBackpack,
      );
      expect(typed.message(l10n), contains('a TX Backpack, not a receiver'));

      const untyped = WrongDeviceKind(expected: DeviceKind.rxTx);
      expect(untyped.message(l10n), contains('a Backpack, not a receiver'));
    });

    test('wrong Backpack type names both types', () {
      const error = WrongDeviceKind(
        expected: DeviceKind.txBackpack,
        found: DeviceKind.vrxBackpack,
      );
      expect(
        error.message(l10n),
        l10n.flashErrorWrongBackpackType('VRx Backpack', 'TX Backpack'),
      );
    });
  });

  group('FlashingController.flash with a Backpack connected', () {
    ProviderContainer container() {
      final c = ProviderContainer(
        overrides: [configViewModelProvider.overrideWith(_NoRxTx.new)],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('hard-blocks with WrongDeviceKind before any other check', () async {
      final c = container();
      await c.read(configViewModelProvider.future);
      c
          .read(connectedBackpackProvider.notifier)
          .set(_backpack(DeviceKind.txBackpack));

      await c.read(flashingControllerProvider.notifier).flash(force: true);

      final state = c.read(flashingControllerProvider);
      expect(state.error, isA<WrongDeviceKind>());
      expect(state.status, FlashingStatus.error);
      expect(state.status, isNot(FlashingStatus.mismatch));
    });

    test('without a Backpack the RX/TX checks run as before', () async {
      final c = container();
      await c.read(configViewModelProvider.future);

      await c.read(flashingControllerProvider.notifier).flash();

      expect(c.read(flashingControllerProvider).error, isA<NoTargetSelected>());
    });
  });
}
