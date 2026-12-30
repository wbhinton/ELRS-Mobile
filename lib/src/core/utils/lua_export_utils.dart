import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart' show Uint8List, rootBundle;

/// The ExpressLRS radio scripts bundled with the app, from
/// https://github.com/ExpressLRS/Lua/releases. To update, replace the files in
/// `assets/lua/` and the version in [package] and `pubspec.yaml`.
enum LuaExport {
  /// The current tool, bind phrase manager and widgets, to extract to the SD
  /// card root. Needs EdgeTX 2.12.1+ and ExpressLRS 3.5.4+.
  package('expresslrs-lua-v1.2.0.zip', 'application/zip'),

  /// The original single-file script, for older EdgeTX, OpenTX and radios
  /// with too little memory for [package].
  legacy('elrs.lua', 'application/octet-stream');

  const LuaExport(this.fileName, this.mimeType);

  final String fileName;
  final String mimeType;

  String get asset => 'assets/lua/$fileName';
}

/// The part of [FilePicker.saveFile] used here, so tests can replace it.
typedef SaveFile = Future<Uri?> Function({
  required String fileName,
  required Uint8List bytes,
  String mimeType,
});

class LuaExportUtils {
  /// Opens the system "Save As" dialog for [export]. Returns false when the
  /// user cancels it.
  static Future<bool> save(
    LuaExport export, {
    SaveFile saveFile = FilePicker.saveFile,
  }) async {
    final data = await rootBundle.load(export.asset);
    final saved = await saveFile(
      fileName: export.fileName,
      bytes: data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      mimeType: export.mimeType,
    );
    return saved != null;
  }
}
