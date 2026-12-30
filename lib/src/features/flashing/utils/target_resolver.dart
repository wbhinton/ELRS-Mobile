import 'dart:convert';

import 'package:archive/archive.dart';

import '../domain/target_definition.dart';
import 'hardware_config_merger.dart';

class TargetResolver {
  /// Resolves the final hardware layout: the target's layout file from
  /// [hardwareZip] (hardware.zip) with the target's overlay applied.
  ///
  /// The archive keeps receiver and transmitter layouts in `RX/` and `TX/`,
  /// and the same file name can exist in both with different pins. So only the
  /// folder of the target's own type is searched: a missing layout is an
  /// error, never a reason to use the other one.
  static Map<String, dynamic> resolveLayout(
    TargetDefinition target,
    Archive hardwareZip,
  ) {
    final layoutFile = target.config['layout_file'] as String?;
    if (layoutFile == null) {
      throw Exception('Target config parsing error: layout_file is missing.');
    }

    final path = '${target.deviceType}/$layoutFile';
    final file = hardwareZip.findFile(path);
    if (file == null) {
      throw Exception('Could not find layout "$path" in hardware archive.');
    }

    final content = utf8.decode(file.content as List<int>);
    return HardwareConfigMerger.mergeOverlay(
      jsonDecode(content) as Map<String, dynamic>,
      target.config['overlay'] as Map<String, dynamic>?,
    );
  }
}
