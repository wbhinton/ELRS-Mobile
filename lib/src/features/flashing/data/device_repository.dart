// Copyright (C) 2026  Weston Hinton [wbhinton@gmail.com]
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.

import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/networking/device_dio.dart';
import '../../../core/networking/expected_reboot_drop.dart';
import '../utils/firmware_assembler.dart';

part 'device_repository.g.dart';

/// The whole image was sent but the device dropped the connection without
/// replying. ExpressLRS replies `"ok"` and only then reboots (200 ms later),
/// so this usually means it lost power or crashed while writing — though a
/// reply can occasionally be lost on a weak link after a real success.
/// Either way the outcome is unknown and must not be reported as success.
class FlashUnconfirmedException implements Exception {
  const FlashUnconfirmedException(this.cause);
  final String cause;

  @override
  String toString() => cause;
}

/// The connection dropped part-way through the upload, and it could not be
/// restarted.
///
/// ExpressLRS starts its updater on the first bytes of an upload and never
/// stops it when the connection drops, so the device is left mid-update: a
/// new upload is written on top of the old one and fails. Nothing was
/// installed, and power-cycling the device clears it. ESP32 can also be reset
/// over the network (see [DeviceRepository.flashFirmware]); ESP8285 cannot.
class UploadInterruptedException implements Exception {
  const UploadInterruptedException(this.cause);
  final String cause;

  @override
  String toString() => 'Upload interrupted: $cause';
}

/// The image about to be uploaded doesn't start with the header the device's
/// chip requires, so the device would reject it. Thrown before anything is
/// sent.
class FirmwareImageException implements Exception {
  const FirmwareImageException(this.message);
  final String message;

  @override
  String toString() => message;
}

/// ESP image header magic byte. Both the ESP8266 and ESP32 OTA updaters
/// refuse an image whose first byte isn't this ("Wrong Magic Byte").
const _espImageMagic = 0xE9;

/// Checks that [upload], the bytes exactly as they will be sent, is an image
/// the device will accept. The ESP8285 updater unpacks gzip, so a gzipped
/// upload is checked unpacked; ESP32 updaters take raw images only, so a
/// gzipped one fails. Other platforms pass.
@visibleForTesting
void checkFirmwareImage(Uint8List upload, String? platform) {
  if (platform == null || !platform.startsWith('esp')) return;
  final gzipped = upload.length >= 2 && upload[0] == 0x1f && upload[1] == 0x8b;
  final Uint8List image;
  if (gzipped && platform == 'esp8285') {
    try {
      image = Uint8List.fromList(GZipDecoder().decodeBytes(upload));
    } catch (e) {
      throw FirmwareImageException('Firmware image is not valid gzip: $e');
    }
  } else {
    image = upload;
  }
  if (image.isEmpty) {
    throw const FirmwareImageException('Firmware image is empty');
  }
  if (image[0] != _espImageMagic) {
    throw FirmwareImageException(
      'Firmware image does not start with the ESP header byte '
      '(found 0x${image[0].toRadixString(16).padLeft(2, '0')}, '
      'expected 0xe9) for $platform',
    );
  }
}

@riverpod
DeviceRepository deviceRepository(Ref ref) {
  final dio = ref.watch(localDioProvider);
  return DeviceRepository(dio);
}

class DeviceRepository {
  final Dio _dio;

  /// Waits before each upload retry; its length is the number of retries.
  final List<Duration> retryDelays;
  static final _log = Logger('DeviceRepository');

  static const defaultRetryDelays = [
    Duration(seconds: 1),
    Duration(seconds: 3),
  ];

  DeviceRepository(this._dio, {this.retryDelays = defaultRetryDelays});

  /// Flashes the firmware to the device.
  /// Endpoint: POST /update
  ///
  /// [firmwareData] is the binary data of the firmware file.
  /// [onSendProgress] is an optional callback for upload progress.
  ///
  /// Optional parameters for Unified Firmware Building (ESP only):
  /// [productName], [luaName], [uid], [hardwareLayout], [wifiSsid], [wifiPassword].
  /// If [hardwareLayout] is provided, the firmware will be built using [FirmwareAssembler].
  Future<({Uint8List bytes, String filename})> buildFirmwarePayload(
    Uint8List firmwareData,
    String filename, {
    String? productName,
    String? luaName,
    List<int>? uid,
    Map<String, dynamic>? hardwareLayout,
    String? wifiSsid,
    String? wifiPassword,
    String? platform,
    int? domain,
    int? wifiOnInterval,
    bool isTx = false,
  }) async {
    Uint8List dataToUpload;
    String filenameToUpload;

    // Check if Unified Building is requested/possible
    if (hardwareLayout != null &&
        productName != null &&
        luaName != null &&
        uid != null &&
        platform != null) {
      _log.info('Building Unified Firmware for $productName ($platform)...');

      Uint8List baseFirmware = firmwareData;
      if (filename.endsWith('.gz')) {
        final decompressed = GZipDecoder().decodeBytes(firmwareData);
        baseFirmware = Uint8List.fromList(decompressed);
      }

      dataToUpload = FirmwareAssembler.assembleEspUnified(
        firmware: baseFirmware,
        productName: productName,
        luaName: luaName,
        uid: uid,
        hardwareLayout: hardwareLayout,
        platform: platform,
        wifiSsid: wifiSsid ?? '',
        wifiPassword: wifiPassword ?? '',
        domain: domain,
        wifiOnInterval: wifiOnInterval,
        isTx: isTx,
      );
      // Unified firmware is always a .bin before compression
      filenameToUpload = filename.endsWith('.gz')
          ? filename.substring(0, filename.length - 3)
          : filename;
      if (!filenameToUpload.endsWith('.bin')) filenameToUpload += '.bin';

      _log.info('Unified Firmware Built. Size: ${dataToUpload.length} bytes');
    } else {
      dataToUpload = firmwareData;
      filenameToUpload = filename;
    }

    // Targeted Compression Logic
    if (platform == 'esp8285') {
      _log.info('Compressing firmware for ESP8285...');
      final compressed = GZipEncoder().encode(dataToUpload);
      if (compressed == null) {
        throw Exception('Failed to compress firmware payload.');
      }
      dataToUpload = Uint8List.fromList(compressed);
      if (!filenameToUpload.endsWith('.gz')) filenameToUpload += '.gz';
    } else if (platform != null && platform.startsWith('esp32')) {
      _log.info('Using raw bytes for ESP32 ($platform)');
      if (filenameToUpload.endsWith('.gz')) {
        filenameToUpload = filenameToUpload.substring(
          0,
          filenameToUpload.length - 3,
        );
      }
    } else {
      _log.info('Skipping compression for platform: $platform');
    }

    checkFirmwareImage(dataToUpload, platform);

    int trimmingDelta = 0;
    if (platform != null) {
      final trimmedEnd = FirmwareAssembler.findFirmwareEnd(
        firmwareData,
        platform,
      );
      trimmingDelta = firmwareData.length - trimmedEnd;
    }
    _log.info('Trimming Delta: $trimmingDelta');
    _log.info('Final Byte Count: ${dataToUpload.length}');

    return (bytes: dataToUpload, filename: filenameToUpload);
  }

  Future<void> flashFirmware(
    Uint8List firmwareData,
    String filename, {
    void Function(int, int)? onSendProgress,
    // Unified Builder Params
    String? productName,
    String? luaName,
    List<int>? uid,
    Map<String, dynamic>? hardwareLayout,
    String? wifiSsid,
    String? wifiPassword,
    String? platform,
    int? domain,
    int? wifiOnInterval,
    bool isTx = false,
    bool force = false,
    VoidCallback? onUploadRetry,
  }) async {
    try {
      final payload = await buildFirmwarePayload(
        firmwareData,
        filename,
        productName: productName,
        luaName: luaName,
        uid: uid,
        hardwareLayout: hardwareLayout,
        wifiSsid: wifiSsid,
        wifiPassword: wifiPassword,
        platform: platform,
        domain: domain,
        wifiOnInterval: wifiOnInterval,
        isTx: isTx,
      );

      // ESP8285 uploads are always gzipped; a raw ESP image is ESP32, whose
      // updater can be reset over the network after a dropped upload.
      final canResetUpdater =
          payload.bytes.isNotEmpty && payload.bytes[0] == _espImageMagic;
      var resetUpdater = false;
      var retriedAbort = false;

      for (var attempt = 1; ; attempt++) {
        final _UploadResult result;
        try {
          result = await _postUpdate(payload, force, onSendProgress);
        } on _UploadDropped catch (drop) {
          final e = drop.error;
          // A drop once the last byte left is ambiguous (see
          // [FlashUnconfirmedException]); never retry it.
          if (drop.complete) {
            if (isExpectedRebootSocketDrop(e)) {
              _log.warning(
                'Device dropped the connection without replying: $e',
              );
              throw FlashUnconfirmedException(e.message ?? e.toString());
            }
            throw e;
          }
          final canRetry =
              attempt <= retryDelays.length &&
              // Each connect timeout already took the full connect timeout.
              !(e.type == DioExceptionType.connectionTimeout && attempt > 1);

          if (drop.sentBytes == 0) {
            // The device never received any of the upload, so it hasn't
            // started updating: trying again is always safe.
            if (!canRetry || !isRetryableConnectionError(e)) throw e;
            _log.warning('Upload could not start ($e); retrying.');
          } else {
            // Part of the image reached the device, which is now stuck
            // mid-update until it is reset.
            _log.warning('Upload dropped after ${drop.sentBytes} bytes: $e');
            if (!canRetry ||
                !canResetUpdater ||
                resetUpdater ||
                !await _resetUpdater()) {
              throw UploadInterruptedException(e.message ?? e.toString());
            }
            resetUpdater = true;
          }
          onUploadRetry?.call();
          await Future<void>.delayed(retryDelays[attempt - 1]);
          continue;
        }

        final response = result.response;
        _log.info('Device response: ${response.data}');
        final status = _responseStatus(response.data);
        // "Aborted" is the update an earlier, dropped upload left running:
        // this upload landed on top of it, and the failure cleared it, so the
        // next upload starts cleanly (seen on an ESP32 receiver after a WiFi
        // drop). Nothing was installed, so trying again is safe.
        if (status == 'error' &&
            _responseMessage(response.data).trim().toLowerCase() == 'aborted' &&
            !retriedAbort &&
            attempt <= retryDelays.length) {
          _log.warning('Device reported a leftover aborted update; retrying.');
          retriedAbort = true;
          onUploadRetry?.call();
          await Future<void>.delayed(retryDelays[attempt - 1]);
          continue;
        }
        if (status == 'mismatch') {
          // Let the upper layer handle mismatch via confirmForceUpdate
          throw Exception('mismatch');
        } else if (status != null && status != 'ok') {
          throw Exception(
            'Flashing failed: ${_responseMessage(response.data)}',
          );
        }
        _log.info('Flash successful!');
        return;
      }
    } on FlashUnconfirmedException {
      rethrow;
    } on UploadInterruptedException {
      rethrow;
    } catch (e) {
      throw Exception('Failed to flash firmware: $e');
    }
  }

  /// Sends one `/update` request. A network failure is reported as
  /// [_UploadDropped] with how far the upload got.
  Future<_UploadResult> _postUpdate(
    ({Uint8List bytes, String filename}) payload,
    bool force,
    void Function(int, int)? onSendProgress,
  ) async {
    // A FormData can only be sent once, so each attempt builds its own.
    final formData = FormData.fromMap({
      'upload': MultipartFile.fromBytes(
        payload.bytes,
        filename: payload.filename,
      ),
    });
    // Bypassing chunked encoding by explicitly evaluating payload size
    final evaluatedLength = formData.length;
    var sentBytes = 0;
    var uploadComplete = false;

    try {
      final response = await _dio.post(
        '/update',
        data: formData,
        // The `force` arg makes the device skip its target-name check and
        // commit the image in this same request (supported since 2.x).
        queryParameters: force ? {'force': '1'} : null,
        options: Options(
          headers: {
            Headers.contentLengthHeader: evaluatedLength,
            'X-FileSize': payload.bytes.length.toString(),
          },
          receiveTimeout: const Duration(seconds: 120),
          sendTimeout: const Duration(seconds: 120),
        ),
        onSendProgress: (sent, total) {
          _log.info(
            'Upload Progress: ${(sent / total * 100).toStringAsFixed(1)}%',
          );
          sentBytes = sent;
          if (total > 0 && sent >= total) uploadComplete = true;
          onSendProgress?.call(sent, total);
        },
      );
      return _UploadResult(response);
    } on DioException catch (e) {
      // An HTTP error reply or a cancel is an answer, not a dropped upload.
      if (e.type == DioExceptionType.badResponse ||
          e.type == DioExceptionType.cancel) {
        rethrow;
      }
      throw _UploadDropped(e, sentBytes: sentBytes, complete: uploadComplete);
    }
  }

  /// Cancels the update an interrupted upload left running on an ESP32, so
  /// a new upload starts cleanly. This is the cancel the device's own web
  /// page sends (any `/forceupdate` action other than `confirm`). Returns
  /// whether the device answered.
  Future<bool> _resetUpdater() async {
    try {
      _log.info('Cancelling the interrupted update on the device...');
      await _dio.post(
        '/forceupdate',
        data: FormData.fromMap({'action': 'cancel'}),
        options: Options(
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      return true;
    } catch (e) {
      _log.warning('Could not cancel the interrupted update: $e');
      return false;
    }
  }

  /// Confirms a forced update after a target mismatch using Dio.
  Future<void> confirmForceUpdate() async {
    try {
      _log.info('Sending manual action=confirm to /forceupdate...');
      final formData = FormData.fromMap({'action': 'confirm'});

      final response = await _dio.post('/forceupdate', data: formData);

      // The device answers HTTP 200 even when the commit fails (e.g. nothing
      // is in its OTA buffer), so the status field is the real result.
      _log.info('Force confirm response: ${response.data}');
      final status = _responseStatus(response.data);
      if (status != null && status != 'ok') {
        throw Exception(_responseMessage(response.data));
      }
    } on DioException catch (e) {
      // The device replies before rebooting, so a drop here is ambiguous too.
      if (isExpectedRebootSocketDrop(e)) {
        _log.warning('Device dropped the connection during force confirm: $e');
        throw FlashUnconfirmedException(e.message ?? e.toString());
      }
      throw Exception('Force update rejected: $e');
    } catch (e) {
      throw Exception('Force update rejected: $e');
    }
  }

  /// Extracts the `status` field from a device JSON reply. Dio only decodes
  /// bodies whose content type it recognises, so string bodies are decoded
  /// here too. Returns null for replies that aren't status JSON (very old
  /// firmware), which callers treat as success as before.
  static String? _responseStatus(Object? data) =>
      _decodeResponse(data)?['status']?.toString();

  static String _responseMessage(Object? data) =>
      _decodeResponse(data)?['msg']?.toString() ?? '$data';

  static Map<String, dynamic>? _decodeResponse(Object? data) {
    if (data is Map<String, dynamic>) return data;
    if (data is String) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) return decoded;
      } on FormatException {
        return null;
      }
    }
    return null;
  }
}

class _UploadResult {
  const _UploadResult(this.response);
  final Response<dynamic> response;
}

/// The `/update` request failed on the network, after [sentBytes] bytes of
/// the body; [complete] when the whole body had been sent.
class _UploadDropped implements Exception {
  const _UploadDropped(
    this.error, {
    required this.sentBytes,
    required this.complete,
  });
  final DioException error;
  final int sentBytes;
  final bool complete;
}

/// Whether [e] is a network failure worth retrying when the device received
/// none of the request: refused, reset, timed out connecting, or briefly
/// unreachable while the phone settles on the device's WiFi.
@visibleForTesting
bool isRetryableConnectionError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.connectionError:
    case DioExceptionType.sendTimeout:
      return true;
    case DioExceptionType.unknown:
      final description = '${e.message} ${e.error}'.toLowerCase();
      return const [
        'connection refused',
        'connection reset',
        'connection closed',
        'broken pipe',
        'software caused connection abort',
        'network is unreachable',
        'no route to host',
      ].any(description.contains);
    default:
      return false;
  }
}
