import 'package:freezed_annotation/freezed_annotation.dart';

part 'backpack_release.freezed.dart';

/// A Backpack release listed in the Artifactory index: [version] is the tag
/// (`1.5.9`) and [hash] the commit that names its `firmware.zip` folder.
@freezed
abstract class BackpackRelease with _$BackpackRelease {
  const factory BackpackRelease({
    required String version,
    required String hash,
  }) = _BackpackRelease;
}
