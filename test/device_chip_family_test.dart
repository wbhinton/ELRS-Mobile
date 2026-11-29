import 'dart:async';

import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/flashing/data/targets_provider.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:elrs_mobile/src/features/flashing/domain/target_definition.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flashing_controller.dart';
import 'package:elrs_mobile/src/features/flashing/utils/device_target_match.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

// Entries as in targets.json: the Pocket's factory firmware reports its old
// Zorro target name, which names no chip.
const _pocket = TargetDefinition(
  vendor: 'RadioMaster',
  name: 'RadioMaster Pocket Internal 2.4GHz TX',
  platform: 'esp32',
  firmware: 'Unified_ESP32_2400_TX',
  priorTargetName: 'RadioMaster_Zorro_2400_TX',
  config: {'product_name': 'RadioMaster Pocket Internal 2.4GHz TX'},
);
const _nanoRx = TargetDefinition(
  vendor: 'BETAFPV',
  name: 'BETAFPV 2.4GHz Nano RX',
  platform: 'esp8285',
  firmware: 'Unified_ESP8285_2400_RX',
  priorTargetName: 'BETAFPV_Nano_2400_RX',
  config: {'product_name': 'BETAFPV 2.4GHz Nano RX'},
);
const _catalog = [_pocket, _nanoRx];

String? _chip({required String target, String product = 'ELRS Device'}) =>
    deviceChipFamily(
      _catalog,
      deviceTarget: target,
      deviceProductName: product,
    );

class _Device extends ConfigViewModel {
  _Device(this.config);
  final RuntimeConfig config;
  @override
  FutureOr<RuntimeConfig?> build() => config;
}

void main() {
  group('deviceChipFamily', () {
    test('reads the chip from a unified target name', () {
      expect(_chip(target: 'UNIFIED_ESP32_2400_TX'), 'esp32');
      expect(_chip(target: 'UNIFIED_ESP8285_2400_RX'), 'esp8285');
    });

    test('looks up the product the device reports', () {
      expect(
        _chip(target: 'TX', product: 'RadioMaster Pocket Internal 2.4GHz TX'),
        'esp32',
      );
    });

    test('looks up an old per-product target name, ignoring case', () {
      expect(_chip(target: 'RadioMaster_Zorro_2400_TX'), 'esp32');
      expect(_chip(target: 'BETAFPV_NANO_2400_RX'), 'esp8285');
    });

    test('is unknown when nothing identifies the chip', () {
      expect(_chip(target: 'Legacy Target'), isNull);
      expect(
        _chip(target: 'SOME_UNKNOWN_TARGET', product: 'Mystery RX'),
        isNull,
      );
    });
  });

  test('an ESP8285 image is blocked for a Pocket on factory firmware, '
      'even with force', () async {
    final c = ProviderContainer(
      overrides: [
        configViewModelProvider.overrideWith(
          () => _Device(
            const RuntimeConfig(
              productName: 'RadioMaster Pocket Internal 2.4GHz TX',
              target: 'RadioMaster_Zorro_2400_TX',
            ),
          ),
        ),
        targetsProvider.overrideWith((ref) async => _catalog),
      ],
    );
    addTearDown(c.dispose);
    c.listen(configViewModelProvider, (_, _) {});
    await c.read(configViewModelProvider.future);

    final controller = c.read(flashingControllerProvider.notifier)
      ..selectTarget(_nanoRx)
      ..selectVersion('3.5.3');
    await controller.flash(force: true);

    final state = c.read(flashingControllerProvider);
    expect(state.status, FlashingStatus.error);
    expect(
      state.error,
      isA<ChipMismatch>()
          .having((e) => e.deviceChip, 'deviceChip', 'esp32')
          .having((e) => e.targetChip, 'targetChip', 'esp8285'),
    );
  });
}
