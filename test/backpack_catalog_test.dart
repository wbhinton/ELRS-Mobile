import 'dart:convert';
import 'dart:io';

import 'package:elrs_mobile/src/features/backpack/data/backpack_catalog.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_target.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:flutter_test/flutter_test.dart';

List<BackpackTarget> _fixture(String version) {
  final json = jsonDecode(
    File('test/fixtures/backpack/targets_$version.json').readAsStringSync(),
  );
  return parseBackpackCatalog(json as Map<String, dynamic>);
}

void main() {
  group('parseBackpackCatalog', () {
    test('reads the kind from the category key', () {
      final catalog = _fixture('1.5.9');
      final kinds = catalog.map((t) => t.kind).toSet();
      expect(kinds, {
        DeviceKind.txBackpack,
        DeviceKind.vrxBackpack,
        DeviceKind.timerBackpack,
        DeviceKind.aatBackpack,
      });
    });

    test('skips unknown categories and malformed entries', () {
      final catalog = parseBackpackCatalog({
        'acme': {
          'name': 'Acme',
          'txbp': {
            'good': {
              'product_name': 'Good',
              'firmware': 'ESP_TX_Backpack',
              'platform': 'esp8285',
              'upload_methods': ['wifi'],
            },
            'no_platform': {
              'product_name': 'Bad',
              'firmware': 'ESP_TX_Backpack',
            },
          },
          'future': {
            'x': {
              'product_name': 'Future',
              'firmware': 'F',
              'platform': 'esp32',
            },
          },
        },
      });
      expect(catalog.map((t) => t.productName), ['Good']);
    });
  });

  group('selectableTargetsByVendor', () {
    test('1.5.9 yields 65 txbp targets grouped by vendor and sorted', () {
      final grouped = selectableTargetsByVendor(
        _fixture('1.5.9').where((t) => t.kind == DeviceKind.txBackpack),
      );
      final all = grouped.values.expand((p) => p).toList();
      expect(all, hasLength(65));
      expect(all.every((t) => t.kind == DeviceKind.txBackpack), isTrue);
      expect(
        all.where((t) => t.platform == 'esp8285').length,
        48,
        reason: 'ESP_TX_Backpack targets',
      );
      expect(
        all.where((t) => t.platform == 'esp32-c3').length,
        17,
        reason: 'ESP32C3_TX_Backpack targets',
      );

      final vendors = grouped.keys.toList();
      expect(
        vendors,
        [...vendors]
          ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase())),
      );
      for (final products in grouped.values) {
        final names = products.map((t) => t.productName).toList();
        expect(
          names,
          [...names]
            ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase())),
        );
      }
    });

    test('1.5.0 excludes stm8285 entries', () {
      final all = selectableTargetsByVendor(
        _fixture('1.5.0'),
      ).values.expand((p) => p);
      expect(all.where((t) => t.platform == 'stm8285'), isEmpty);
      expect(all, isNotEmpty);
    });

    test('requires wifi, rejects zip, and rejects unsupported platforms', () {
      BackpackTarget target({
        List<String> methods = const ['wifi'],
        String platform = 'esp8285',
        DeviceKind kind = DeviceKind.txBackpack,
      }) => BackpackTarget(
        vendorKey: 'v',
        vendorName: 'V',
        kind: kind,
        targetKey: 't',
        productName: 'P',
        firmware: 'ESP_TX_Backpack',
        platform: platform,
        uploadMethods: methods,
      );

      expect(target().isSelectable, isTrue);
      expect(target(platform: 'esp32-s3').isSelectable, isTrue);
      expect(target(methods: const ['uart']).isSelectable, isFalse);
      expect(target(methods: const ['wifi', 'zip']).isSelectable, isFalse);
      expect(target(platform: 'stm8285').isSelectable, isFalse);
      expect(target(kind: DeviceKind.vrxBackpack).isSelectable, isTrue);
      expect(target(kind: DeviceKind.timerBackpack).isSelectable, isFalse);
      expect(target(kind: DeviceKind.aatBackpack).isSelectable, isFalse);
    });
  });

  test('1.5.9 offers VRx targets, including the HDZero Goggles', () {
    final vrx = selectableTargetsByVendor(
      _fixture('1.5.9').where((t) => t.kind == DeviceKind.vrxBackpack),
    ).values.expand((p) => p).toList();
    expect(vrx, isNotEmpty);
    expect(vrx.every((t) => t.kind == DeviceKind.vrxBackpack), isTrue);
    expect(
      vrx.where((t) => t.firmware == 'HDZero_Goggle_ESP32_Backpack'),
      isNotEmpty,
    );
  });

  group('resolveBackpackChip', () {
    final catalog = _fixture('1.5.9');

    test('uses the catalog when its entries agree on one platform', () {
      expect(
        resolveBackpackChip('NuclearHazard_Backpack', catalog: catalog),
        'esp32',
      );
      expect(
        resolveBackpackChip('RX5808_ESP01F_Backpack', catalog: catalog),
        'esp8285',
      );
    });

    test('falls back to the chip named in the target', () {
      expect(resolveBackpackChip('ESP32C3_TX_Backpack'), 'esp32-c3');
    });

    test('maps the ESP_ prefix to esp8285 without a catalog', () {
      expect(resolveBackpackChip('ESP_TX_BACKPACK'), 'esp8285');
    });

    test('is null when nothing identifies the chip', () {
      expect(resolveBackpackChip('Mystery_Backpack', catalog: catalog), isNull);
    });

    test('does not trust a firmware shared across chip families', () {
      final stm = _fixture(
        '1.5.0',
      ).where((t) => t.firmware == 'STM_TX_Backpack');
      expect(resolveBackpackChip('STM_TX_Backpack', catalog: stm), isNull);
    });
  });
}
