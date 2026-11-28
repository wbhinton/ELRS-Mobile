import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../firmware_manager/presentation/widgets/cache_storage_header.dart';
import '../../../firmware_manager/presentation/widgets/firmware_manager_error_strip.dart';
import '../../../firmware_manager/presentation/widgets/firmware_version_row.dart';
import '../../../settings/presentation/settings_controller.dart';
import '../backpack_releases_controller.dart';

/// The Backpack tab of the Firmware Manager. Offline it lists the cached
/// versions, as the release index is unreachable.
class BackpackFirmwareTab extends ConsumerWidget {
  const BackpackFirmwareTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(backpackReleasesControllerProvider);
    final controller = ref.read(backpackReleasesControllerProvider.notifier);
    final limit = ref.watch(
      settingsControllerProvider.select((s) => s.maxCachedVersions),
    );
    final versions = state.isOffline
        ? state.cachedVersions
        : [for (final release in state.releases) release.version];

    return Column(
      children: [
        CacheStorageHeader(
          sizeMb: state.cacheSizeMb,
          count: state.cachedVersions.length,
          limit: limit,
        ),
        if (state.error != null) FirmwareManagerErrorStrip(error: state.error!),
        Expanded(
          child: state.isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemExtent: 72.0,
                  itemCount: versions.length,
                  itemBuilder: (context, index) {
                    final version = versions[index];
                    return FirmwareVersionRow(
                      version: version,
                      isCached: state.cachedVersions.contains(version),
                      progress: state.downloadProgress[version],
                      onDownload: () => controller.download(version),
                      onDelete: () => controller.delete(version),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
