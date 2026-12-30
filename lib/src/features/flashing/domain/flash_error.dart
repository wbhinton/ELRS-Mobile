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

import '../../config/domain/device_identity.dart';
import '../utils/local_firmware.dart';
import '../utils/regulatory_domain.dart';

/// What went wrong during a flash or firmware download.
///
/// The controller reports *which* error occurred; the screen turns it into
/// localised text. Text that comes from the device or the network is carried
/// verbatim in [detail] and shown untranslated, since it's what a user would
/// paste into a bug report.
sealed class FlashError {
  const FlashError();

  /// Stable identifier for analytics, independent of display language.
  String get code;

  /// Untranslated device/network message, when there is one.
  String? get detail => null;
}

final class NoTargetSelected extends FlashError {
  const NoTargetSelected();
  @override
  String get code => 'no_target';
}

final class NoVersionSelected extends FlashError {
  const NoVersionSelected();
  @override
  String get code => 'no_version';
}

final class NoDeviceConnected extends FlashError {
  const NoDeviceConnected();
  @override
  String get code => 'no_device';
}

/// Prompts the user to confirm flashing without a binding phrase.
final class NoBindPhrase extends FlashError {
  const NoBindPhrase();
  @override
  String get code => 'no_bind_phrase';
}

/// The selected firmware is built for a different chip than the device.
final class ChipMismatch extends FlashError {
  const ChipMismatch({required this.deviceChip, required this.targetChip});
  final String deviceChip;
  final String targetChip;
  @override
  String get code => 'chip_mismatch';
}

/// Firmware files are missing from the cache and couldn't be fetched,
/// usually because the phone is on the device's hotspot.
/// The selected firmware version is too old to have the selected domain.
final class DomainNotInVersion extends FlashError {
  const DomainNotInVersion(this.domain);
  final SubGhzDomain domain;
  @override
  String get code => 'domain_not_in_version';
}

final class OfflineMissingFiles extends FlashError {
  const OfflineMissingFiles({required this.duringFlash});

  /// True when this happened while flashing rather than saving a binary;
  /// the advice differs slightly.
  final bool duringFlash;
  @override
  String get code => 'offline_missing_files';
}

final class FlashFailed extends FlashError {
  const FlashFailed(this.detail);
  @override
  final String detail;
  @override
  String get code => 'flash_failed';
}

/// The device dropped the connection after receiving the image but before
/// replying, so whether the flash took is unknown.
final class FlashUnconfirmed extends FlashError {
  const FlashUnconfirmed(this.detail);
  @override
  final String detail;
  @override
  String get code => 'flash_unconfirmed';
}

/// The connected device's address was lost (for example after a Wi-Fi
/// change), so there is nowhere to send the firmware.
final class DeviceAddressMissing extends FlashError {
  const DeviceAddressMissing();
  @override
  String get code => 'no_device_address';
}

/// The firmware image built for upload failed the app's own header check, so
/// it was not sent.
final class InvalidFirmwareImage extends FlashError {
  const InvalidFirmwareImage(this.detail);
  @override
  final String detail;
  @override
  String get code => 'invalid_image';
}

/// The device refused the image because it doesn't start with the header its
/// chip expects ("Wrong Magic Byte"). Nothing was written.
final class ImageRejectedByDevice extends FlashError {
  const ImageRejectedByDevice(this.detail);
  @override
  final String detail;
  @override
  String get code => 'wrong_magic_byte';
}

/// The device has no room for the image ("Not Enough Space").
/// The connection dropped during the upload and the device was left
/// mid-update; see `UploadInterruptedException`.
final class UploadInterrupted extends FlashError {
  const UploadInterrupted(this.detail);
  @override
  final String detail;
  @override
  String get code => 'upload_interrupted';
}

final class ImageTooLargeForDevice extends FlashError {
  const ImageTooLargeForDevice(this.detail);
  @override
  final String detail;
  @override
  String get code => 'not_enough_space';
}

final class DownloadFailed extends FlashError {
  const DownloadFailed(this.detail);
  @override
  final String detail;
  @override
  String get code => 'download_failed';
}

/// The connected device runs a different firmware family than the one being
/// flashed (RX/TX vs Backpack, or one Backpack type vs another). Never
/// forceable: the wrong image leaves the device unusable.
/// A firmware file picked from local storage that can't be flashed; see
/// [LocalFirmwareProblem].
final class LocalFirmwareRejected extends FlashError {
  const LocalFirmwareRejected(
    this.problem, {
    this.imageChip,
    this.deviceChip,
    this.detail,
  });

  factory LocalFirmwareRejected.from(LocalFirmwareException e) =>
      LocalFirmwareRejected(
        e.problem,
        imageChip: e.imageChip,
        deviceChip: e.deviceChip,
        detail: e.detail,
      );

  final LocalFirmwareProblem problem;
  final String? imageChip;
  final String? deviceChip;
  @override
  final String? detail;
  @override
  String get code => 'local_file_rejected';
}

/// The picked firmware file could not be read.
final class LocalFirmwareUnreadable extends FlashError {
  const LocalFirmwareUnreadable(this.detail);
  @override
  final String detail;
  @override
  String get code => 'local_file_unreadable';
}

final class WrongDeviceKind extends FlashError {
  const WrongDeviceKind({required this.expected, this.found});

  /// The kind of firmware the user is trying to flash.
  final DeviceKind expected;

  /// The kind of device that is connected. `null` means a Backpack that did
  /// not report its type.
  final DeviceKind? found;

  @override
  String get code => 'wrong_device_kind';
}

/// Strips the nested `Exception: ` prefixes that wrapping adds, leaving the
/// underlying message readable.
String describeFailure(Object error) =>
    error.toString().replaceAll('Exception: ', '');

/// A stable, language-independent class for a failure, for analytics.
///
/// Device and network messages vary in wording and case between firmware
/// versions and platforms; this maps the ones that matter to fixed codes so
/// the dashboard doesn't have to match message text.
String failureCode(Object error) {
  final msg = error.toString().toLowerCase();
  if (msg.contains('no host specified')) return 'no_host';
  if (msg.startsWith('upload interrupted')) return 'upload_interrupted';
  if (msg.contains('magic byte')) return 'wrong_magic_byte';
  if (msg.contains('not enough space')) return 'not_enough_space';
  if (msg.contains('mismatch')) return 'target_mismatch';
  if (msg.contains('connection refused')) return 'connection_refused';
  if (msg.contains('connection reset') ||
      msg.contains('connection closed') ||
      msg.contains('broken pipe')) {
    return 'connection_reset';
  }
  if (msg.contains('timed out') || msg.contains('timeout')) return 'timeout';
  if (msg.contains('failed host lookup')) return 'host_lookup';
  if (msg.contains('network is unreachable') ||
      msg.contains('no route to host')) {
    return 'unreachable';
  }
  return 'other';
}
