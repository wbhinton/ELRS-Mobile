import 'package:archive/archive.dart';
import 'package:elrs_mobile/src/core/utils/lua_export_utils.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakePicker {
  _FakePicker(this.result);

  final Uri? result;
  String? fileName;
  Uint8List? bytes;

  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    String mimeType = '',
  }) async {
    this.fileName = fileName;
    this.bytes = bytes;
    return result;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('saves the scripts package, laid out for the SD card root', () async {
    final picker = _FakePicker(Uri.file('/saved.zip'));

    expect(
      await LuaExportUtils.save(LuaExport.package, saveFile: picker.saveFile),
      isTrue,
    );
    expect(picker.fileName, LuaExport.package.fileName);

    final names = ZipDecoder()
        .decodeBytes(picker.bytes!)
        .files
        .map((f) => f.name);
    expect(
      names,
      containsAll([
        'SCRIPTS/TOOLS/ExpressLRS/main.lua',
        'SCRIPTS/TOOLS/ExpressLRSBind/main.lua',
        'SCRIPTS/ELRS/crsf.lua',
        'WIDGETS/ELRSTelemetry/main.lua',
      ]),
    );
  });

  test('saves the legacy script', () async {
    final picker = _FakePicker(Uri.file('/elrs.lua'));

    expect(
      await LuaExportUtils.save(LuaExport.legacy, saveFile: picker.saveFile),
      isTrue,
    );
    expect(picker.fileName, 'elrs.lua');
    expect(
      String.fromCharCodes(picker.bytes!),
      startsWith('-- TNS|ExpressLRS|TNE'),
    );
  });

  test('reports a cancelled save', () async {
    final picker = _FakePicker(null);
    expect(
      await LuaExportUtils.save(LuaExport.package, saveFile: picker.saveFile),
      isFalse,
    );
  });
}
