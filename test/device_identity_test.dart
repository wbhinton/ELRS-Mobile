import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsd/nsd.dart';

Uint8List _b(String s) => Uint8List.fromList(utf8.encode(s));

Service _svc(String name, {Map<String, Uint8List?>? txt}) => Service(
  name: name,
  type: '_http._tcp',
  host: 'dev.local',
  addresses: [InternetAddress('192.168.4.1')],
  txt: txt,
);

void main() {
  group('DeviceKind', () {
    test('only rxTx is not a backpack and exposes no keys', () {
      expect(DeviceKind.rxTx.isBackpack, isFalse);
      expect(DeviceKind.rxTx.mdnsType, isNull);
      expect(DeviceKind.rxTx.catalogKey, isNull);
      for (final k in DeviceKind.values.where((k) => k.isBackpack)) {
        expect(k.mdnsType, isNotNull);
        expect(k.catalogKey, isNotNull);
      }
      expect(DeviceKind.txBackpack.catalogKey, 'txbp');
    });
  });

  group('mdnsDeviceRecordFrom', () {
    test('TXT type wins over instance prefix', () {
      final r = mdnsDeviceRecordFrom(
        _svc('elrs_rx_AABB', txt: {'type': _b('txbp')}),
      );
      expect(r.kind, DeviceKind.txBackpack);
    });

    test('rx and tx TXT types map to rxTx', () {
      expect(
        mdnsDeviceRecordFrom(_svc('x', txt: {'type': _b('rx')})).kind,
        DeviceKind.rxTx,
      );
      expect(
        mdnsDeviceRecordFrom(_svc('x', txt: {'type': _b('tx')})).kind,
        DeviceKind.rxTx,
      );
    });

    test('instance prefix distinguishes elrs_tx_ from elrs_txbp_', () {
      expect(mdnsDeviceRecordFrom(_svc('elrs_tx_AABB')).kind, DeviceKind.rxTx);
      expect(
        mdnsDeviceRecordFrom(_svc('elrs_txbp_AABB')).kind,
        DeviceKind.txBackpack,
      );
      expect(
        mdnsDeviceRecordFrom(_svc('elrs_vrx_AABB')).kind,
        DeviceKind.vrxBackpack,
      );
      expect(
        mdnsDeviceRecordFrom(_svc('elrs_timer_AABB')).kind,
        DeviceKind.timerBackpack,
      );
      expect(
        mdnsDeviceRecordFrom(_svc('elrs_aat_AABB')).kind,
        DeviceKind.aatBackpack,
      );
      expect(
        mdnsDeviceRecordFrom(_svc('elrs_txbp')).kind,
        DeviceKind.txBackpack,
      );
    });

    test('unknown type and non-ELRS name leave kind null', () {
      expect(
        mdnsDeviceRecordFrom(_svc('printer', txt: {'type': _b('zzz')})).kind,
        isNull,
      );
    });

    test('decodes TXT values and tolerates malformed bytes', () {
      final r = mdnsDeviceRecordFrom(
        _svc(
          'elrs_txbp_AA',
          txt: {
            'target': _b('ESP_TX_BACKPACK'),
            'version': Uint8List.fromList([0x31, 0x2e, 0xff, 0x35]),
            'product': null,
          },
        ),
      );
      expect(r.target, 'ESP_TX_BACKPACK');
      expect(r.version, isNotNull);
      expect(r.product, isNull);
      expect(r.host, '192.168.4.1');
      expect(r.instanceName, 'elrs_txbp_AA');
    });
  });

  group('isBackpackConfigResponse', () {
    test('true for a backpack /config', () {
      expect(
        isBackpackConfigResponse({
          'config': {
            'ssid': 'home',
            'mode': 'STA',
            'product_name': 'AXIS Thor 2.4GHz TX',
          },
        }),
        isTrue,
      );
    });

    test('false for RX 3.x (options)', () {
      expect(
        isBackpackConfigResponse({
          'options': {
            'uid': [1, 2, 3, 4, 5, 6],
          },
          'config': {'ssid': 'a', 'mode': 'AP', 'product_name': 'x'},
        }),
        isFalse,
      );
    });

    test('false for TX 4.x (settings)', () {
      expect(
        isBackpackConfigResponse({
          'settings': {'product_name': 'x'},
          'options': {},
          'config': {
            'uid': [1],
            'ssid': 'a',
            'mode': 'AP',
          },
        }),
        isFalse,
      );
    });

    test('false for 4.x failure-state (config with uid, no options)', () {
      expect(
        isBackpackConfigResponse({
          'config': {
            'uid': [1, 2, 3, 4, 5, 6],
            'ssid': 'a',
            'mode': 'AP',
            'product_name': 'x',
          },
        }),
        isFalse,
      );
      expect(
        isBackpackConfigResponse({
          'config': {'mode': 'AP'},
        }),
        isFalse,
      );
      expect(isBackpackConfigResponse({}), isFalse);
    });
  });
}
