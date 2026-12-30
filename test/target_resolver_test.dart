import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/features/flashing/data/targets_repository.dart';
import 'package:elrs_mobile/src/features/flashing/domain/target_definition.dart';
import 'package:elrs_mobile/src/features/flashing/utils/target_resolver.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeCache implements FirmwareCacheService {
  @override
  Future<File> saveTargetJson(String version, String json) async => File('');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StaticAdapter implements HttpClientAdapter {
  _StaticAdapter(this.body);
  final String body;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(body, 200);
}

Map<String, dynamic> _json(ArchiveFile file) =>
    jsonDecode(utf8.decode(file.content as List<int>)) as Map<String, dynamic>;

ArchiveFile _file(String name, Map<String, dynamic> json) {
  final bytes = utf8.encode(jsonEncode(json));
  return ArchiveFile(name, bytes.length, bytes);
}

void main() {
  group('TargetResolver.resolveLayout', () {
    final archive = Archive()
      ..addFile(_file('RX/Shared.json', {'serial_rx': 3, 'led': 16}))
      ..addFile(_file('TX/Shared.json', {'serial_rx': 13, 'power_max': 5}))
      ..addFile(_file('RX/Only RX.json', {'serial_rx': 3}));

    TargetDefinition target(
      String deviceType,
      String layout, {
      Map<String, dynamic>? overlay,
    }) => TargetDefinition(
      vendor: 'v',
      name: 'n',
      deviceType: deviceType,
      config: {'layout_file': layout, 'overlay': ?overlay},
    );

    test('takes a layout name shared by RX and TX from the own folder', () {
      expect(
        TargetResolver.resolveLayout(target('TX', 'Shared.json'), archive),
        {'serial_rx': 13, 'power_max': 5},
      );
      expect(
        TargetResolver.resolveLayout(target('RX', 'Shared.json'), archive),
        {'serial_rx': 3, 'led': 16},
      );
    });

    test('applies the overlay on top of the layout', () {
      expect(
        TargetResolver.resolveLayout(
          target('TX', 'Shared.json', overlay: {'power_max': 3}),
          archive,
        ),
        {'serial_rx': 13, 'power_max': 3},
      );
    });

    test('never falls back to the other device type', () {
      expect(
        () =>
            TargetResolver.resolveLayout(target('TX', 'Only RX.json'), archive),
        throwsException,
      );
    });
  });

  test('every ExpressLRS target gets the layout of its own type', () async {
    // The hardware.zip ExpressLRS published with 4.2.0-RC1.
    final hardware = ZipDecoder().decodeBytes(
      File('test/fixtures/hardware/hardware.zip').readAsBytesSync(),
    );
    final targetsJson = utf8.decode(
      hardware.findFile('targets.json')!.content as List<int>,
    );
    final dio = Dio()..httpClientAdapter = _StaticAdapter(targetsJson);
    final targets = await TargetsRepository(dio, _FakeCache()).fetchTargets();

    final wrong = <String>[];
    var checked = 0;
    for (final target in targets) {
      final layoutFile = target.config['layout_file'];
      if (layoutFile == null) continue;
      final folder = target.category.startsWith('tx') ? 'TX' : 'RX';
      final expected = {
        ..._json(hardware.findFile('$folder/$layoutFile')!),
        ...?(target.config['overlay'] as Map<String, dynamic>?),
      };
      final actual = TargetResolver.resolveLayout(target, hardware);
      if (jsonEncode(actual) != jsonEncode(expected)) wrong.add(target.name);
      checked++;
    }

    expect(checked, greaterThan(250));
    expect(wrong, isEmpty);
  });
}
