import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';

import '../domain/backpack_target.dart';
import 'backpack_catalog.dart';

const _catalogEntry = 'firmware/hardware/targets.json';

/// Reads the target catalog out of a cached Backpack release package. Runs in
/// an isolate: decoding a ~25 MB zip would otherwise stall the UI.
Future<List<BackpackTarget>> loadBackpackCatalog(String zipPath) =>
    compute(_readCatalog, zipPath);

Future<List<BackpackTarget>> _readCatalog(String zipPath) async {
  final archive = ZipDecoder().decodeBytes(await File(zipPath).readAsBytes());
  final entry = archive.findFile(_catalogEntry);
  if (entry == null) {
    throw const FormatException('Backpack package has no target catalog');
  }
  final json = jsonDecode(utf8.decode(entry.content as List<int>));
  if (json is! Map<String, dynamic>) {
    throw const FormatException('Backpack target catalog is not a JSON object');
  }
  return parseBackpackCatalog(json);
}
