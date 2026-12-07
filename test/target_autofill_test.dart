import 'dart:async';

import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/flashing/data/targets_provider.dart';
import 'package:elrs_mobile/src/features/flashing/domain/target_definition.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flashing_controller.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/target_selectors.dart';
import 'package:elrs_mobile/src/features/flashing/utils/device_target_match.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _rp1 = TargetDefinition(
  vendor: 'RadioMaster',
  name: 'RadioMaster RP1 2.4GHz RX',
  config: {'product_name': 'RadioMaster RP1 2.4GHz RX'},
);
const _ep2 = TargetDefinition(
  vendor: 'HappyModel',
  name: 'HappyModel EP2 2.4GHz RX',
  config: {'product_name': 'HappyModel EP2 2.4GHz RX'},
);
const _br900 = TargetDefinition(
  vendor: 'BetaFPV',
  name: 'BetaFPV SuperD 900MHz RX',
  frequencyType: '900MHz',
  config: {'product_name': 'BETAFPV SuperD 900MHz RX'},
);
const _catalog = [_rp1, _ep2, _br900];

/// Stands in for the live device connection; [connect] swaps the device.
class _FakeConfigViewModel extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;

  void connect(String productName) =>
      state = AsyncData(RuntimeConfig(productName: productName));
}

void main() {
  group('device target matching', () {
    test('finds a target by name, then by product_name', () {
      expect(findTargetForDevice(_catalog, 'happymodel ep2 2.4ghz rx'), _ep2);
      expect(findTargetForDevice(_catalog, 'BETAFPV SuperD 900MHz RX'), _br900);
    });

    test('finds nothing for unknown or generic names', () {
      expect(findTargetForDevice(_catalog, 'Some Other RX'), isNull);
      expect(findTargetForDevice(_catalog, 'ELRS Device'), isNull);
      expect(findTargetForDevice(_catalog, 'Unknown Device'), isNull);
    });

    test('a generic device name never counts as a mismatch', () {
      expect(targetMatchesDevice(_rp1, 'ELRS Device'), isTrue);
      expect(targetMatchesDevice(_rp1, ' radiomaster rp1 2.4ghz rx '), isTrue);
      expect(targetMatchesDevice(_rp1, 'HappyModel EP2 2.4GHz RX'), isFalse);
    });
  });

  group('target autofill', () {
    late ProviderContainer container;
    late _FakeConfigViewModel device;
    FlashingController controller() =>
        container.read(flashingControllerProvider.notifier);
    FlashingState state() => container.read(flashingControllerProvider);

    setUp(() async {
      container = ProviderContainer(
        overrides: [
          configViewModelProvider.overrideWith(_FakeConfigViewModel.new),
          targetsProvider.overrideWith((ref) async => _catalog),
        ],
      );
      addTearDown(container.dispose);
      // Keep the auto-dispose config provider alive for the whole test.
      container.listen(configViewModelProvider, (_, _) {});
      await container.read(configViewModelProvider.future);
      device = container.read(
        configViewModelProvider.notifier,
      ) as _FakeConfigViewModel;
    });

    test('fills in the target and its dropdowns from the device', () async {
      device.connect('RadioMaster RP1 2.4GHz RX');
      await controller().autoSelectFromConnectedDevice();

      expect(state().selectedTarget, _rp1);
      expect(state().selectedVendor, 'RadioMaster');
      expect(state().selectedFrequency, '2.4GHz');
      expect(state().targetAutoSelected, isTrue);
    });

    test(
      'replaces an auto-filled target when a different RX connects',
      () async {
        device.connect('RadioMaster RP1 2.4GHz RX');
        await controller().autoSelectFromConnectedDevice();

        device.connect('BETAFPV SuperD 900MHz RX');
        await controller().autoSelectFromConnectedDevice();

        expect(state().selectedTarget, _br900);
        expect(state().selectedVendor, 'BetaFPV');
        expect(state().selectedFrequency, '900MHz');
        expect(state().targetAutoSelected, isTrue);
      },
    );

    test(
      'keeps the auto-filled target when the device is unrecognised',
      () async {
        device.connect('RadioMaster RP1 2.4GHz RX');
        await controller().autoSelectFromConnectedDevice();

        device.connect('ELRS Device');
        await controller().autoSelectFromConnectedDevice();

        expect(state().selectedTarget, _rp1);
      },
    );

    test('never replaces a target the pilot picked by hand', () async {
      controller().selectTarget(_ep2);
      expect(state().targetAutoSelected, isFalse);

      device.connect('RadioMaster RP1 2.4GHz RX');
      await controller().autoSelectFromConnectedDevice();

      expect(state().selectedTarget, _ep2);
    });

    test('useConnectedDeviceTarget overrides a hand-picked target', () async {
      controller().selectTarget(_ep2);
      device.connect('RadioMaster RP1 2.4GHz RX');

      final found = await controller().useConnectedDeviceTarget();

      expect(found, isTrue);
      expect(state().selectedTarget, _rp1);
      expect(state().targetAutoSelected, isTrue);
    });

    test('useConnectedDeviceTarget reports when nothing matches', () async {
      controller().selectTarget(_ep2);
      device.connect('Some Other RX');

      expect(await controller().useConnectedDeviceTarget(), isFalse);
      expect(state().selectedTarget, _ep2);
    });

    test('connectedDeviceTarget follows the connected device', () async {
      container.listen(connectedDeviceTargetProvider, (_, _) {});
      await container.read(targetsProvider.future);
      expect(container.read(connectedDeviceTargetProvider), isNull);

      device.connect('HappyModel EP2 2.4GHz RX');
      expect(container.read(connectedDeviceTargetProvider), _ep2);

      device.connect('ELRS Device');
      expect(container.read(connectedDeviceTargetProvider), isNull);
    });
  });
}
