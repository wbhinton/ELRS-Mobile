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
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:logging/logging.dart';

import '../../flashing/utils/firmware_assembler.dart';

const int _optionsSize = 512;
const int _trailerSize = 2048;

/// Everything [buildBackpackUploadPayload] needs, as plain values so it can be
/// sent to an isolate with `compute`.
///
/// [uid] is empty when the pilot has no bind phrase; Wi-Fi keys are omitted when
/// [wifiSsid] is empty.
class BackpackBuildRequest {
  const BackpackBuildRequest({
    required this.zipPath,
    required this.firmware,
    required this.platform,
    required this.productName,
    this.uid = const [],
    this.wifiSsid = '',
    this.wifiPassword = '',
    this.wifiOnInterval = 60,
    this.flashDiscriminator,
  });

  /// Cached Backpack release package.
  final String zipPath;

  /// Catalog `firmware` value; the image lives at `firmware/<firmware>/firmware.bin`.
  final String firmware;
  final String platform;
  final String productName;
  final List<int> uid;
  final String wifiSsid;
  final String wifiPassword;
  final int wifiOnInterval;

  /// Random when null. Tests pin it to reproduce a Web Flasher reference.
  final int? flashDiscriminator;
}

/// The bytes to POST to `/update`, and the upload file name that tells the
/// device how to treat them.
class BackpackUploadPayload {
  const BackpackUploadPayload({
    required this.bytes,
    required this.filename,
    required this.imageLength,
  });

  final Uint8List bytes;
  final String filename;

  /// Length of the image before any compression.
  final int imageLength;
}

/// Builds the image exactly as the ExpressLRS Web Flasher does for a Backpack:
/// trimmed firmware, the options JSON padded to 512 bytes, then 2048 zero bytes.
/// None of the RX/TX blocks (product name, Lua name, hardware layout) are written.
///
/// Options and the bind phrase are never logged or put in an error message.
class BackpackFirmwareBuilder {
  static final _log = Logger('BackpackFirmwareBuilder');

  static const _esp8285 = 'esp8285';

  static bool _isEsp32(String platform) => platform.startsWith('esp32');

  static void _requireKnownPlatform(String platform) {
    if (platform != _esp8285 && !_isEsp32(platform)) {
      throw FormatException('Unsupported Backpack platform: $platform');
    }
  }

  static Uint8List build({
    required Uint8List firmware,
    required String platform,
    required String productName,
    List<int> uid = const [],
    String wifiSsid = '',
    String wifiPassword = '',
    int wifiOnInterval = 60,
    int? flashDiscriminator,
  }) {
    _requireKnownPlatform(platform);

    final magicOffset = platform == _esp8285 ? 0x1000 : 0;
    if (magicOffset >= firmware.length || firmware[magicOffset] != 0xE9) {
      throw const FormatException(
        'Backpack firmware does not start with the ESP image magic byte',
      );
    }
    final end = FirmwareAssembler.findFirmwareEnd(firmware, platform);
    if (end > firmware.length) {
      throw const FormatException('Backpack firmware image is truncated');
    }

    final ssid = _sanitize(wifiSsid);
    final options = <String, Object>{
      'flash-discriminator':
          flashDiscriminator ?? Random.secure().nextInt(0x7FFFFFFE) + 1,
      if (uid.isNotEmpty) 'uid': uid,
      'wifi-on-interval': wifiOnInterval,
      if (ssid.isNotEmpty) ...{
        'wifi-ssid': ssid,
        'wifi-password': _sanitize(wifiPassword),
      },
      'product-name': productName,
    };
    final optionsBytes = utf8.encode(jsonEncode(options));
    if (optionsBytes.length > _optionsSize) {
      throw FormatException(
        'Backpack options are ${optionsBytes.length} bytes; the limit is $_optionsSize',
      );
    }

    final image = Uint8List(end + _optionsSize + _trailerSize)
      ..setRange(0, end, firmware)
      ..setRange(end, end + optionsBytes.length, optionsBytes);
    _log.info(
      'Built Backpack image: platform=$platform, firmware=${firmware.length} '
      'bytes, trimmed=$end, image=${image.length} bytes',
    );
    return image;
  }

  /// The one place that decides how an image is sent: ESP8285 is gzipped (the
  /// Web Flasher does the same and the device inflates it), ESP32 is raw.
  static BackpackUploadPayload encodeForUpload(
    Uint8List image,
    String platform,
  ) {
    _requireKnownPlatform(platform);

    if (platform != _esp8285) {
      _log.info('Uploading raw image: ${image.length} bytes');
      return BackpackUploadPayload(
        bytes: image,
        filename: 'firmware.bin',
        imageLength: image.length,
      );
    }
    final compressed = GZipEncoder().encode(image);
    if (compressed == null) {
      throw StateError('Failed to compress the Backpack image');
    }
    _log.info(
      'Uploading gzip image: ${image.length} -> ${compressed.length} bytes',
    );
    return BackpackUploadPayload(
      bytes: Uint8List.fromList(compressed),
      filename: 'firmware.bin.gz',
      imageLength: image.length,
    );
  }

  static String _sanitize(String value) => value.trim().replaceAll('\x00', '');
}

/// Reads the firmware out of the cached package and builds the upload payload.
/// Top-level and free of closures so it can run under `compute`.
Future<BackpackUploadPayload> buildBackpackUploadPayload(
  BackpackBuildRequest request,
) async {
  final entry = 'firmware/${request.firmware}/firmware.bin';
  final zipBytes = await File(request.zipPath).readAsBytes();
  final Archive archive;
  try {
    archive = ZipDecoder().decodeBytes(zipBytes);
  } catch (_) {
    throw const FormatException('Backpack package is not a valid zip');
  }
  final file = archive.findFile(entry);
  if (file == null) {
    throw FormatException('Backpack package has no $entry');
  }

  final image = BackpackFirmwareBuilder.build(
    firmware: Uint8List.fromList(file.content as List<int>),
    platform: request.platform,
    productName: request.productName,
    uid: request.uid,
    wifiSsid: request.wifiSsid,
    wifiPassword: request.wifiPassword,
    wifiOnInterval: request.wifiOnInterval,
    flashDiscriminator: request.flashDiscriminator,
  );
  return BackpackFirmwareBuilder.encodeForUpload(image, request.platform);
}
