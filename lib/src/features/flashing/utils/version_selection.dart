import '../../../core/utils/version_utils.dart';
import '../domain/target_definition.dart';

/// The [versions] that can be flashed to [target], newest first.
List<String> supportedVersionsFor(
  Iterable<String> versions,
  TargetDefinition? target,
) {
  final minVersion = target?.minVersion ?? '';
  return versions
      .where(
        (v) =>
            (minVersion.isEmpty || isVersionAtLeast(v, minVersion)) &&
            // ExpressLRS 4.0 dropped STM32.
            !(target?.platform == 'stm32' && isVersionAtLeast(v, '4.0.0')),
      )
      .toList()
    ..sort((a, b) => compareVersions(b, a));
}

/// The version to have selected when [supported] can be flashed.
///
/// A version the pilot picked is kept while it can be flashed. Otherwise the
/// newest final release is used, and a release candidate only when there is no
/// final release, e.g. for hardware that needs an unreleased version.
/// [preselected] is what this last returned, so that its own choice is not
/// mistaken for the pilot's when the target changes.
String? preselectVersion(
  List<String> supported, {
  required String? selected,
  required String? preselected,
}) {
  if (supported.isEmpty) return selected;
  final pickedByPilot = selected != null && selected != preselected;
  if (pickedByPilot && supported.contains(selected)) return selected;
  return defaultVersionOf(supported);
}
