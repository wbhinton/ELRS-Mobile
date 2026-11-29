import 'dart:async';

import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/config/state/connected_backpack_provider.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_mode.dart';
import 'package:elrs_mobile/src/features/flashing/state/flash_mode_controller.dart';
import 'package:elrs_mobile/src/features/flashing/state/flashing_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _backpack = BackpackIdentity(
  ip: '10.0.0.1',
  kind: DeviceKind.txBackpack,
  source: DeviceIdentitySource.mdns,
);

class _Config extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;

  void connect() => state = AsyncData(
    RuntimeConfig.fromJson({
      'product_name': 'Test RX',
      'target': 'Unified_ESP32_2400_RX',
      'version': '3.4.0',
    }),
  );

  void disconnect() => state = const AsyncData(null);
}

ProviderContainer _container() {
  final container = ProviderContainer(
    overrides: [configViewModelProvider.overrideWith(_Config.new)],
  );
  addTearDown(container.dispose);
  // The controller only follows connection changes while it is alive.
  container.listen(flashModeControllerProvider, (_, _) {});
  return container;
}

/// Lets the controller apply a switch it deferred past the current build.
Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  FlashMode mode(ProviderContainer c) => c.read(flashModeControllerProvider);

  test('defaults to RX/TX with nothing connected', () {
    final container = _container();
    expect(mode(container), FlashMode.rxTx);
    expect(container.read(connectedFlashModeProvider), isNull);
  });

  test('follows a Backpack connecting', () async {
    final container = _container();
    container.read(connectedBackpackProvider.notifier).set(_backpack);
    await _settle();
    expect(mode(container), FlashMode.backpack);
  });

  test('follows an RX/TX connecting after a Backpack', () async {
    final container = _container();
    container.read(connectedBackpackProvider.notifier).set(_backpack);
    container.read(connectedBackpackProvider.notifier).clear();
    (container.read(configViewModelProvider.notifier) as _Config).connect();
    await container.pump();
    expect(mode(container), FlashMode.rxTx);
    expect(container.read(connectedFlashModeProvider), FlashMode.rxTx);
  });

  test('a manual choice sticks while nothing is connected', () {
    final container = _container();
    container
        .read(flashModeControllerProvider.notifier)
        .select(FlashMode.backpack);
    expect(mode(container), FlashMode.backpack);
    expect(container.read(connectedFlashModeProvider), isNull);
  });

  test(
    'a manual choice is replaced when the connected family changes',
    () async {
      final container = _container();
      container
          .read(flashModeControllerProvider.notifier)
          .select(FlashMode.rxTx);
      container.read(connectedBackpackProvider.notifier).set(_backpack);
      await _settle();
      expect(mode(container), FlashMode.backpack);
    },
  );

  testWidgets(
    'a switch triggered by a widget build is applied after the build',
    (tester) async {
      // Alive but unwatched, as while the flashing screen is closed: the
      // Backpack connecting is only noticed when the screen first watches
      // the controller, inside its build.
      final container = ProviderContainer(
        overrides: [configViewModelProvider.overrideWith(_Config.new)],
      );
      addTearDown(container.dispose);
      container.read(flashModeControllerProvider);
      container.read(connectedBackpackProvider.notifier).set(_backpack);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: Consumer(
            builder: (context, ref, _) => Text(
              ref.watch(flashModeControllerProvider).name,
              textDirection: TextDirection.ltr,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(mode(container), FlashMode.backpack);
    },
  );

  test('does not switch mid-flash', () async {
    final container = _container();
    container.read(isFlashingProvider.notifier).setFlashing(true);
    container.read(connectedBackpackProvider.notifier).set(_backpack);
    await container.pump();
    expect(mode(container), FlashMode.rxTx);
  });

  test('syncToConnectedDevice overrides a manual choice on open', () async {
    final container = _container();
    container.read(isFlashingProvider.notifier).setFlashing(true);
    container.read(connectedBackpackProvider.notifier).set(_backpack);
    await container.pump();
    container.read(isFlashingProvider.notifier).setFlashing(false);
    expect(mode(container), FlashMode.rxTx);

    container
        .read(flashModeControllerProvider.notifier)
        .syncToConnectedDevice();
    expect(mode(container), FlashMode.backpack);
  });

  test('syncToConnectedDevice keeps the mode when nothing is connected', () {
    final container = _container();
    final controller = container.read(flashModeControllerProvider.notifier);
    controller.select(FlashMode.backpack);
    controller.syncToConnectedDevice();
    expect(mode(container), FlashMode.backpack);
  });
}
