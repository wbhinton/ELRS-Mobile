import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:elrs_mobile/src/core/networking/discovery_service.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsd/nsd.dart';

Uint8List _b(String s) => Uint8List.fromList(utf8.encode(s));

Service _svc(String name, String ip, {String? type, String? target}) {
  final txt = <String, Uint8List?>{
    if (type != null) 'type': _b(type),
    if (target != null) 'target': _b(target),
  };
  return Service(
    name: name,
    type: '_http._tcp',
    host: '$name.local',
    addresses: [InternetAddress(ip)],
    txt: txt.isEmpty ? null : txt,
  );
}

List<String?> _collect(Stream<String?> stream) {
  final events = <String?>[];
  stream.listen(events.add);
  return events;
}

void main() {
  group('routeDiscoveredService', () {
    test('only positively backpack-typed records go to the backpack route', () {
      DiscoveryRoute route(DeviceKind? kind) =>
          routeDiscoveredService(MdnsDeviceRecord(kind: kind));

      expect(route(DeviceKind.txBackpack), DiscoveryRoute.backpack);
      expect(route(DeviceKind.vrxBackpack), DiscoveryRoute.backpack);
      expect(route(DeviceKind.rxTx), DiscoveryRoute.targetIp);
      expect(route(null), DiscoveryRoute.targetIp);
    });
  });

  group('DiscoveryService.handleServices', () {
    late DiscoveryService service;
    late List<String?> targetIps;
    late List<String?> backpacks;

    setUp(() {
      service = DiscoveryService();
      targetIps = _collect(service.targetIpStream);
      backpacks = _collect(service.backpackStream);
    });

    test(
      'RX/TX and untyped services reach targetIpStream, first only',
      () async {
        service.handleServices([
          _svc('elrs_rx_AABB', '10.0.0.5', type: 'rx'),
          _svc('ExpressLRS TX', '10.0.0.6'),
        ]);
        await Future<void>.delayed(Duration.zero);

        expect(targetIps, ['10.0.0.5']);
        expect(backpacks, isEmpty);
      },
    );

    test(
      'a backpack is routed to backpackStream, not targetIpStream',
      () async {
        service.handleServices([
          _svc('elrs_txbp_AABB', '192.168.4.1', type: 'txbp'),
        ]);
        await Future<void>.delayed(Duration.zero);

        expect(targetIps, isEmpty);
        expect(backpacks, ['192.168.4.1']);
      },
    );

    test('instance prefix routes a backpack without a TXT type', () async {
      service.handleServices([_svc('elrs_txbp_AABB', '192.168.4.1')]);
      await Future<void>.delayed(Duration.zero);

      expect(targetIps, isEmpty);
      expect(backpacks, ['192.168.4.1']);
    });

    test(
      'an RX/TX seen alongside a backpack still reaches targetIpStream',
      () async {
        service.handleServices([
          _svc('elrs_txbp_AABB', '192.168.4.1', type: 'txbp'),
          _svc('elrs_tx_CCDD', '10.0.0.9', type: 'tx'),
        ]);
        await Future<void>.delayed(Duration.zero);

        expect(targetIps, ['10.0.0.9']);
        expect(backpacks, ['192.168.4.1']);
      },
    );

    test('recordFor exposes the parsed TXT of every ELRS service', () {
      service.handleServices([
        _svc(
          'elrs_txbp_AABB',
          '192.168.4.1',
          type: 'txbp',
          target: 'ESP_TX_BACKPACK',
        ),
        _svc('printer', '10.0.0.2'),
      ]);

      final record = service.recordFor('192.168.4.1');
      expect(record?.kind, DeviceKind.txBackpack);
      expect(record?.target, 'ESP_TX_BACKPACK');
      expect(service.recordFor('10.0.0.2'), isNull);
    });

    test(
      'found state is per session: repeats are ignored until reset',
      () async {
        final bp = _svc('elrs_txbp_AABB', '192.168.4.1', type: 'txbp');
        service.handleServices([bp]);
        service.handleServices([bp]);
        service.resetFoundState();
        service.handleServices([bp]);
        await Future<void>.delayed(Duration.zero);

        expect(backpacks, ['192.168.4.1', '192.168.4.1']);
      },
    );
  });
}
