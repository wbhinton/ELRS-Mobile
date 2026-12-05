import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:elrs_mobile/src/features/flashing/data/device_repository.dart';
import 'package:flutter_test/flutter_test.dart';

/// Scripted device: [respond] decides what the "device" does once the request
/// body has been (partly or fully) consumed.
typedef _Respond = FutureOr<ResponseBody> Function(RequestOptions options);

class _FakeDeviceAdapter implements HttpClientAdapter {
  _FakeDeviceAdapter({required this.respond, this.consumeBody = true});

  final _Respond respond;

  /// When false the adapter fails before reading the body, i.e. the device
  /// dropped the connection mid-upload (the last byte never left the phone).
  final bool consumeBody;

  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (consumeBody && requestStream != null) {
      await requestStream.drain<void>();
    }
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Object body, {int status = 200}) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

ResponseBody _text(String body, {int status = 200}) => ResponseBody.fromString(
  body,
  status,
  headers: {
    Headers.contentTypeHeader: ['text/plain'],
  },
);

DioException _drop(RequestOptions options) => DioException(
  requestOptions: options,
  type: DioExceptionType.unknown,
  error: 'Connection reset by peer',
  message: 'Connection reset by peer',
);

({DeviceRepository repo, _FakeDeviceAdapter adapter}) _setup(
  _Respond respond, {
  bool consumeBody = true,
}) {
  final adapter = _FakeDeviceAdapter(
    respond: respond,
    consumeBody: consumeBody,
  );
  final dio = Dio(BaseOptions(baseUrl: 'http://10.0.0.1/'))
    ..httpClientAdapter = adapter;
  return (
    repo: DeviceRepository(
      dio,
      retryDelays: const [Duration.zero, Duration.zero],
    ),
    adapter: adapter,
  );
}

final _firmware = Uint8List.fromList(List<int>.generate(4096, (i) => i & 0xff));

Future<void> _flash(DeviceRepository repo, {bool force = false}) =>
    repo.flashFirmware(_firmware, 'firmware.bin', force: force);

void main() {
  group('DeviceRepository.flashFirmware', () {
    test('succeeds when the device replies ok', () async {
      final t = _setup((_) => _json({'status': 'ok', 'msg': 'done'}));

      await _flash(t.repo);

      expect(t.adapter.requests.single.path, '/update');
    });

    test(
      'succeeds when an ok reply arrives as an unparsed string body',
      () async {
        final t = _setup((_) => _text('{"status":"ok"}'));

        await _flash(t.repo);
      },
    );

    test(
      'treats a reply without a status field as success (old firmware)',
      () async {
        final t = _setup((_) => _text('Update Success'));

        await _flash(t.repo);
      },
    );

    test('surfaces mismatch so the caller can offer Force Flash', () async {
      final t = _setup(
        (_) => _json({'status': 'mismatch', 'msg': 'wrong target'}),
      );

      await expectLater(
        _flash(t.repo),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('mismatch'),
          ),
        ),
      );
    });

    test('fails with the device message on an error reply', () async {
      final t = _setup(
        (_) => _json({'status': 'error', 'msg': 'flash write failed'}),
      );

      await expectLater(
        _flash(t.repo),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            allOf(
              contains('Failed to flash firmware'),
              contains('flash write failed'),
            ),
          ),
        ),
      );
    });

    test('fails on a non-success HTTP reply with a non-JSON body', () async {
      final t = _setup((_) => _text('<html>boom</html>', status: 500));

      await expectLater(
        _flash(t.repo),
        throwsA(
          isA<Exception>().having(
            (e) => e,
            'type',
            isNot(isA<FlashUnconfirmedException>()),
          ),
        ),
      );
    });

    test('a drop before the body is sent is a plain failure', () async {
      final t = _setup((o) => throw _drop(o), consumeBody: false);

      await expectLater(
        _flash(t.repo),
        throwsA(
          allOf(isA<Exception>(), isNot(isA<FlashUnconfirmedException>())),
        ),
      );
    });

    test('a drop after the last byte with no reply is unconfirmed', () async {
      final t = _setup((o) => throw _drop(o));

      await expectLater(
        _flash(t.repo),
        throwsA(isA<FlashUnconfirmedException>()),
      );
    });

    test(
      'a non-drop network error after the last byte is a plain failure',
      () async {
        final t = _setup(
          (o) => throw DioException(
            requestOptions: o,
            type: DioExceptionType.receiveTimeout,
            message: 'receive timed out',
          ),
        );

        await expectLater(
          _flash(t.repo),
          throwsA(
            allOf(isA<Exception>(), isNot(isA<FlashUnconfirmedException>())),
          ),
        );
      },
    );

    test('force re-uploads with force=1; default upload omits it', () async {
      final forced = _setup((_) => _json({'status': 'ok'}));
      await _flash(forced.repo, force: true);
      expect(forced.adapter.requests.single.queryParameters, {'force': '1'});

      final normal = _setup((_) => _json({'status': 'ok'}));
      await _flash(normal.repo);
      expect(normal.adapter.requests.single.queryParameters, isEmpty);
    });
  });

  group('DeviceRepository.confirmForceUpdate', () {
    test('succeeds when /forceupdate replies ok', () async {
      final t = _setup((_) => _json({'status': 'ok'}));

      await t.repo.confirmForceUpdate();

      expect(t.adapter.requests.single.path, '/forceupdate');
    });

    test('fails when /forceupdate replies error with HTTP 200', () async {
      final t = _setup(
        (_) => _json({'status': 'error', 'msg': 'nothing buffered'}),
      );

      await expectLater(
        t.repo.confirmForceUpdate(),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            allOf(
              contains('Force update rejected'),
              contains('nothing buffered'),
            ),
          ),
        ),
      );
    });

    test('a connection drop is reported as unconfirmed', () async {
      final t = _setup((o) => throw _drop(o));

      await expectLater(
        t.repo.confirmForceUpdate(),
        throwsA(isA<FlashUnconfirmedException>()),
      );
    });
  });
}
