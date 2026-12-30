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

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../utils/local_firmware.dart';

part 'local_firmware_source.g.dart';

/// A file the pilot picked: its bytes and its name.
typedef PickedFirmwareFile = ({Uint8List bytes, String name});

@riverpod
LocalFirmwareSource localFirmwareSource(Ref ref) => const LocalFirmwareSource();

/// Lets the pilot pick a firmware file from the phone's storage.
class LocalFirmwareSource {
  const LocalFirmwareSource();

  /// Opens the system file picker. Returns null when the pilot cancels.
  ///
  /// Throws [LocalFirmwareException] for a file over
  /// [maxLocalFirmwareBytes] before reading it into memory.
  Future<PickedFirmwareFile?> pick() async {
    final file = await FilePicker.pickFile(
      // Data layer has no localisations; Android ignores this title.
      dialogTitle: 'Select Firmware File', // l10n-ignore
    );
    if (file == null) return null;

    final length = file.lengthSync() ?? await file.length();
    if (length != null && length > maxLocalFirmwareBytes) {
      throw const LocalFirmwareException(LocalFirmwareProblem.tooLarge);
    }
    return (bytes: await file.readAsBytes(), name: file.name);
  }
}
