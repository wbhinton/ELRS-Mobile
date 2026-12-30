/// Lowest Backpack release that ships the per-release target catalog.
const kMinBackpackVersion = '1.5.0';

/// Compares versions such as `1.5.9`, `v3.5.0` or `4.2.0-RC1`.
///
/// Missing or non-numeric parts count as 0. A pre-release comes before its
/// final release, and `RC2` before `RC10`. Returns a negative number, zero or
/// a positive number when [a] is lower than, equal to or higher than [b].
int compareVersions(String a, String b) {
  final release = _compareRelease(a, b);
  if (release != 0) return release;

  final left = _preRelease(a);
  final right = _preRelease(b);
  if (left == null || right == null) {
    return (left == null ? 1 : 0) - (right == null ? 1 : 0);
  }
  final name = _preReleaseName(left).compareTo(_preReleaseName(right));
  if (name != 0) return name;
  return _preReleaseNumber(left).compareTo(_preReleaseNumber(right));
}

/// Whether [version] is a release candidate or other pre-release.
bool isPreRelease(String version) => _preRelease(version) != null;

/// Whether [version] has what [minimum] introduced. A pre-release counts as
/// its final release: `4.2.0-RC1` is at least `4.2.0`.
bool isVersionAtLeast(String version, String minimum) =>
    _compareRelease(version, minimum) >= 0;

/// The version to preselect: the newest final release, or the newest
/// pre-release when there is nothing else.
String? defaultVersionOf(Iterable<String> versions) {
  final sorted = versions.toList()..sort((a, b) => compareVersions(b, a));
  return sorted.where((v) => !isPreRelease(v)).firstOrNull ??
      sorted.firstOrNull;
}

int _compareRelease(String a, String b) {
  final left = _parts(a);
  final right = _parts(b);
  for (var i = 0; i < 3; i++) {
    final diff = left[i].compareTo(right[i]);
    if (diff != 0) return diff;
  }
  return 0;
}

String? _preRelease(String version) {
  final dash = version.indexOf('-');
  return dash < 0 ? null : version.substring(dash + 1).toUpperCase();
}

final _trailingDigits = RegExp(r'\d+$');

String _preReleaseName(String preRelease) =>
    preRelease.replaceFirst(_trailingDigits, '');

int _preReleaseNumber(String preRelease) =>
    int.tryParse(_trailingDigits.stringMatch(preRelease) ?? '') ?? 0;

List<int> _parts(String version) {
  final clean = version.startsWith('v') ? version.substring(1) : version;
  final parts = clean.split('-').first.split('.');
  return [
    for (var i = 0; i < 3; i++)
      i < parts.length ? int.tryParse(parts[i]) ?? 0 : 0,
  ];
}
