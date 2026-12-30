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

import 'dart:typed_data';

import 'package:archive/archive.dart';

/// Largest firmware file accepted from local storage. Well above any ESP
/// OTA partition ExpressLRS uses, so it only stops files that are plainly
/// not an OTA image from being read into memory and sent.
const maxLocalFirmwareBytes = 8 * 1024 * 1024;

const _espImageMagic = 0xE9;

/// Why a firmware file picked from local storage can't be flashed.
enum LocalFirmwareProblem {
  /// The file has no bytes.
  empty,

  /// The file is larger than [maxLocalFirmwareBytes].
  tooLarge,

  /// Neither a raw ESP image nor a gzipped one (e.g. an STM32 image, a zip
  /// or a text file).
  notEspImage,

  /// A full flash image (bootloader, partition table and app) rather than
  /// the app image an over-the-air update takes.
  mergedImage,

  /// A gzipped image for a device whose updater only takes raw images; only
  /// ESP8285/ESP8266 updaters unpack gzip.
  gzipNotSupported,

  /// The image is built for a different chip than the connected device's.
  chipMismatch,
}

class LocalFirmwareException implements Exception {
  const LocalFirmwareException(
    this.problem, {
    this.imageChip,
    this.deviceChip,
    this.detail,
  });

  final LocalFirmwareProblem problem;

  /// Set for [LocalFirmwareProblem.chipMismatch], in `chipFamilyOf` spelling.
  final String? imageChip;
  final String? deviceChip;

  /// Untranslated detail, when there is one.
  final String? detail;

  @override
  String toString() =>
      'LocalFirmwareException(${problem.name}'
      '${detail == null ? '' : ': $detail'})';
}

/// A firmware file picked from local storage that passed [inspectLocalFirmware].
class LocalFirmware {
  const LocalFirmware({
    required this.bytes,
    required this.name,
    required this.gzipped,
    this.chip,
  });

  /// The file exactly as read.
  final Uint8List bytes;

  /// The file's name, for display and the upload's file name.
  final String name;

  /// Whether [bytes] are gzipped.
  final bool gzipped;

  /// The chip family the image is built for, read from its header; null when
  /// the header doesn't say.
  final String? chip;
}

/// Checks a firmware file the pilot picked, before anything is sent.
///
/// Throws [LocalFirmwareException] for a file that can't be an ESP OTA
/// image. Nothing is changed: a file that passes is uploaded as it is (see
/// [localFirmwareUpload]).
LocalFirmware inspectLocalFirmware(Uint8List bytes, String name) {
  if (bytes.isEmpty) {
    throw const LocalFirmwareException(LocalFirmwareProblem.empty);
  }
  if (bytes.length > maxLocalFirmwareBytes) {
    throw const LocalFirmwareException(LocalFirmwareProblem.tooLarge);
  }

  final gzipped = bytes.length >= 2 && bytes[0] == 0x1f && bytes[1] == 0x8b;
  final Uint8List image;
  if (gzipped) {
    try {
      image = Uint8List.fromList(GZipDecoder().decodeBytes(bytes));
    } catch (e) {
      throw LocalFirmwareException(
        LocalFirmwareProblem.notEspImage,
        detail: 'Not valid gzip: $e',
      );
    }
  } else {
    image = bytes;
  }

  if (image.isEmpty || image[0] != _espImageMagic) {
    throw LocalFirmwareException(
      LocalFirmwareProblem.notEspImage,
      detail: image.isEmpty
          ? 'Empty image'
          : 'First byte is 0x${image[0].toRadixString(16).padLeft(2, '0')}, '
                'expected 0xe9',
    );
  }
  if (_hasPartitionTable(image)) {
    throw const LocalFirmwareException(LocalFirmwareProblem.mergedImage);
  }

  final chip = espImageChip(image);
  if (gzipped && chip != null && chip != 'esp8285') {
    throw const LocalFirmwareException(LocalFirmwareProblem.gzipNotSupported);
  }

  return LocalFirmware(bytes: bytes, name: name, gzipped: gzipped, chip: chip);
}

/// The bytes and file name to upload for [firmware] to a device whose chip
/// family is [deviceChip] (null when unknown).
///
/// The image itself is never changed. A raw image for an ESP8285/ESP8266 is
/// gzipped for the upload, as the app does for its own builds; the device
/// unpacks it, so it installs exactly the file that was picked.
({Uint8List bytes, String filename}) localFirmwareUpload(
  LocalFirmware firmware, {
  String? deviceChip,
}) {
  final imageChip = firmware.chip;
  if (imageChip != null && deviceChip != null && imageChip != deviceChip) {
    throw LocalFirmwareException(
      LocalFirmwareProblem.chipMismatch,
      imageChip: imageChip,
      deviceChip: deviceChip,
    );
  }

  final chip = imageChip ?? deviceChip;
  final base = _baseName(firmware.name);

  if (firmware.gzipped) {
    if (chip != null && chip != 'esp8285') {
      throw const LocalFirmwareException(LocalFirmwareProblem.gzipNotSupported);
    }
    return (bytes: firmware.bytes, filename: '$base.bin.gz');
  }
  if (chip == 'esp8285') {
    final compressed = GZipEncoder().encode(firmware.bytes);
    return (bytes: Uint8List.fromList(compressed!), filename: '$base.bin.gz');
  }
  return (bytes: firmware.bytes, filename: '$base.bin');
}

/// The chip family an ESP app image is built for, in `chipFamilyOf`
/// spelling, or null when its header doesn't say.
///
/// ESP8266/ESP8285 images have no chip field, but always start executing in
/// the ESP8266's IRAM, which no ESP32 maps at that address. ESP32-family
/// images carry a chip ID in their extended header.
String? espImageChip(Uint8List image) {
  if (image.length < 24 || image[0] != _espImageMagic) return null;
  final header = ByteData.sublistView(image);

  final entry = header.getUint32(4, Endian.little);
  if (entry >= 0x40100000 && entry < 0x40110000) return 'esp8285';

  // Extended header: reserved bytes are zero and the hash flag is 0 or 1.
  // Anything else means this isn't an ESP32-family header.
  final reserved = image.sublist(19, 23);
  if (reserved.any((b) => b != 0) || image[23] > 1) return null;

  return switch (header.getUint16(12, Endian.little)) {
    0x0000 => 'esp32',
    0x0002 => 'esp32-s2',
    0x0005 => 'esp32-c3',
    0x0009 => 'esp32-s3',
    0x000C => 'esp32-c2',
    0x000D => 'esp32-c6',
    _ => null,
  };
}

/// A merged flash image has a partition table at 0x8000; an app image
/// almost never has its magic there.
bool _hasPartitionTable(Uint8List image) =>
    image.length > 0x8001 && image[0x8000] == 0xAA && image[0x8001] == 0x50;

String _baseName(String name) {
  var base = name.trim();
  for (final suffix in ['.gz', '.bin']) {
    if (base.toLowerCase().endsWith(suffix)) {
      base = base.substring(0, base.length - suffix.length);
    }
  }
  return base.isEmpty ? 'firmware' : base;
}
