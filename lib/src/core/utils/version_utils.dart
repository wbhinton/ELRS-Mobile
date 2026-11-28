/// Lowest Backpack release that ships the per-release target catalog.
const kMinBackpackVersion = '1.5.0';

/// Compares dotted numeric versions such as `1.5.9` or `v3.5.0`.
///
/// Missing or non-numeric parts count as 0. Returns a negative number, zero or
/// a positive number when [a] is lower than, equal to or higher than [b].
int compareVersions(String a, String b) {
  final left = _parts(a);
  final right = _parts(b);
  for (var i = 0; i < 3; i++) {
    final diff = left[i].compareTo(right[i]);
    if (diff != 0) return diff;
  }
  return 0;
}

List<int> _parts(String version) {
  final clean = version.startsWith('v') ? version.substring(1) : version;
  final parts = clean.split('.');
  return [
    for (var i = 0; i < 3; i++)
      i < parts.length ? int.tryParse(parts[i]) ?? 0 : 0,
  ];
}
