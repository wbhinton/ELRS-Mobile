import 'package:archive/archive.dart';
import 'package:elrs_mobile/src/core/utils/lua_export_utils.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakePicker extends FilePickerPlatform {
  _FakePicker(this.result);

  final Uri? result;
  String? fileName;
  Uint8List? bytes;

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    String mimeType = 'application/octet-stream',
    String? dialogTitle,
    String? initialDirectory,
    Function(FilePickerStatus)? onFileSaving,
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    this.fileName = fileName;
    this.bytes = bytes;
    return result;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FilePickerPlatform original;
  setUp(() => original = FilePickerPlatform.instance);
  tearDown(() => FilePickerPlatform.instance = original);

  test('saves the scripts package, laid out for the SD card root', () async {
    final picker = _FakePicker(Uri.file('/saved.zip'));
    FilePickerPlatform.instance = picker;

    expect(await LuaExportUtils.save(LuaExport.package), isTrue);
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
    FilePickerPlatform.instance = picker;

    expect(await LuaExportUtils.save(LuaExport.legacy), isTrue);
    expect(picker.fileName, 'elrs.lua');
    expect(
      String.fromCharCodes(picker.bytes!),
      startsWith('-- TNS|ExpressLRS|TNE'),
    );
  });

  test('reports a cancelled save', () async {
    FilePickerPlatform.instance = _FakePicker(null);
    expect(await LuaExportUtils.save(LuaExport.package), isFalse);
  });
}
