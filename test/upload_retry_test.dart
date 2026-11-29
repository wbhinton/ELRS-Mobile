import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/features/flashing/data/device_repository.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:flutter_test/flutter_test.dart';

/// What the scripted device does with one request.
typedef _Step = Future<ResponseBody> Function(
  RequestOptions options,
  Stream<Uint8List>? body,
);

/// A device whose answer to each request comes from [steps], in order.
class _ScriptedDevice implements HttpClientAdapter {
  _ScriptedDevice(this.steps);

  final List<_Step> steps;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requests.add(options);
    if (requests.length > steps.length) {
      throw StateError('Unexpected request ${options.path}');
    }
    return steps[requests.length - 1](options, requestStream);
  }

  @override
  void close({bool force = false}) {}

  List<String> get paths => [for (final r in requests) r.path];
}

ResponseBody _json(Object body) => ResponseBody.fromString(
  jsonEncode(body),
  200,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

/// Reads the whole upload, then replies ok.
Future<ResponseBody> _ok(RequestOptions o, Stream<Uint8List>? body) async {
  await body?.drain<void>();
  return _json({'status': 'ok'});
}

/// Fails before reading any of the upload, as a refused connection does.
_Step _refuse({DioExceptionType type = DioExceptionType.connectionError}) =>
    (o, _) async => throw DioException(
      requestOptions: o,
      type: type,
      error: const SocketException('Connection refused'),
      message: 'Connection refused',
    );

/// Reads part of the upload, then the connection resets.
Future<ResponseBody> _dropMidUpload(
  RequestOptions o,
  Stream<Uint8List>? body,
) async {
  var received = 0;
  await for (final chunk in body!) {
    received += chunk.length;
    if (received >= 1024) break;
  }
  throw DioException(
    requestOptions: o,
    type: DioExceptionType.unknown,
    error: 'Connection reset by peer',
    message: 'Connection reset by peer',
  );
}

/// Answers the cancel that resets an interrupted ESP32 update.
Future<ResponseBody> _cancelOk(RequestOptions o, Stream<Uint8List>? body) =>
    _ok(o, body);

Future<ResponseBody> _cancelFails(RequestOptions o, Stream<Uint8List>? _) =>
    throw DioException(
      requestOptions: o,
      type: DioExceptionType.connectionError,
      message: 'Connection refused',
    );

/// A raw ESP32 image (starts 0xE9) and a gzipped ESP8285 one, both large
/// enough to arrive in several chunks.
final _esp32Image = Uint8List.fromList([
  0xE9,
  ...List<int>.filled(256 * 1024, 7),
]);
final _esp8285Upload = Uint8List.fromList([
  0x1F,
  0x8B,
  ...List<int>.filled(256 * 1024, 7),
]);

({DeviceRepository repo, _ScriptedDevice device, List<int> retries}) _setup(
  List<_Step> steps,
) {
  final device = _ScriptedDevice(steps);
  final dio = Dio(BaseOptions(baseUrl: 'http://10.0.0.1/'))
    ..httpClientAdapter = device;
  return (
    repo: DeviceRepository(
      dio,
      retryDelays: const [Duration.zero, Duration.zero],
    ),
    device: device,
    retries: <int>[],
  );
}

Future<void> _flash(
  ({DeviceRepository repo, _ScriptedDevice device, List<int> retries}) t,
  Uint8List image,
) => t.repo.flashFirmware(
  image,
  'firmware.bin',
  onUploadRetry: () => t.retries.add(t.device.requests.length),
);

void main() {
  group('an upload that never reached the device', () {
    test('is retried and succeeds', () async {
      final t = _setup([_refuse(), _ok]);

      await _flash(t, _esp8285Upload);

      expect(t.device.paths, ['/update', '/update']);
      expect(t.retries, hasLength(1));
    });

    test('gives up after two retries with the network error', () async {
      final t = _setup([_refuse(), _refuse(), _refuse()]);

      await expectLater(
        _flash(t, _esp32Image),
        throwsA(
          allOf(
            isA<Exception>().having(
              (e) => failureCode(e),
              'failureCode',
              'connection_refused',
            ),
            isNot(isA<UploadInterruptedException>()),
          ),
        ),
      );
      expect(t.device.paths, ['/update', '/update', '/update']);
      expect(t.retries, hasLength(2));
    });

    test('is retried only once after a connect timeout', () async {
      final timeout = _refuse(type: DioExceptionType.connectionTimeout);
      final t = _setup([timeout, timeout]);

      await expectLater(_flash(t, _esp32Image), throwsA(isA<Exception>()));
      expect(t.device.paths, ['/update', '/update']);
    });
  });

  group('an upload that dropped part-way', () {
    test('on ESP32 cancels the stuck update, then uploads again', () async {
      final t = _setup([_dropMidUpload, _cancelOk, _ok]);

      await _flash(t, _esp32Image);

      expect(t.device.paths, ['/update', '/forceupdate', '/update']);
      expect(t.retries, hasLength(1));
    });

    test('on ESP32 is restarted only once', () async {
      final t = _setup([_dropMidUpload, _cancelOk, _dropMidUpload]);

      await expectLater(
        _flash(t, _esp32Image),
        throwsA(isA<UploadInterruptedException>()),
      );
      expect(t.device.paths, ['/update', '/forceupdate', '/update']);
    });

    test('on ESP32 is not restarted when the cancel fails', () async {
      final t = _setup([_dropMidUpload, _cancelFails]);

      await expectLater(
        _flash(t, _esp32Image),
        throwsA(isA<UploadInterruptedException>()),
      );
      expect(t.retries, isEmpty);
    });

    test(
      'on ESP8285, which cannot be reset remotely, is not retried',
      () async {
        final t = _setup([_dropMidUpload]);

        await expectLater(
          _flash(t, _esp8285Upload),
          throwsA(
            isA<UploadInterruptedException>().having(
              failureCode,
              'failureCode',
              'upload_interrupted',
            ),
          ),
        );
        expect(t.device.paths, ['/update']);
      },
    );
  });

  group('a device left mid-update by an earlier drop', () {
    Future<ResponseBody> aborted(
      RequestOptions o,
      Stream<Uint8List>? body,
    ) async {
      await body?.drain<void>();
      return _json({'status': 'error', 'msg': 'Aborted'});
    }

    test('answers "Aborted" once, and the upload is retried', () async {
      final t = _setup([aborted, _ok]);

      await _flash(t, _esp32Image);

      expect(t.device.paths, ['/update', '/update']);
      expect(t.retries, hasLength(1));
    });

    test('is retried only once', () async {
      final t = _setup([aborted, aborted]);

      await expectLater(
        _flash(t, _esp32Image),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('Aborted'),
          ),
        ),
      );
      expect(t.device.paths, ['/update', '/update']);
    });
  });

  test('any other error reply from the device is never retried', () async {
    final t = _setup([
      (o, body) async {
        await body?.drain<void>();
        return _json({'status': 'error', 'msg': 'Not Enough Space'});
      },
    ]);

    await expectLater(_flash(t, _esp32Image), throwsA(isA<Exception>()));
    expect(t.device.paths, ['/update']);
  });

  test('isRetryableConnectionError', () {
    DioException err(DioExceptionType type, [String? message]) => DioException(
      requestOptions: RequestOptions(),
      type: type,
      message: message,
    );
    expect(
      isRetryableConnectionError(err(DioExceptionType.connectionError)),
      isTrue,
    );
    expect(
      isRetryableConnectionError(
        err(DioExceptionType.unknown, 'Connection reset by peer'),
      ),
      isTrue,
    );
    expect(
      isRetryableConnectionError(
        err(DioExceptionType.unknown, 'No host specified in URI /update'),
      ),
      isFalse,
    );
    expect(
      isRetryableConnectionError(err(DioExceptionType.badResponse)),
      isFalse,
    );
  });
}
