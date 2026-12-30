import 'package:material_ui/material_ui.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

import '../../data/releases_repository.dart';
import '../../../../core/storage/firmware_cache_service.dart';
import '../flashing_controller.dart';
import '../../utils/version_selection.dart';

class VersionSelector extends HookConsumerWidget {
  const VersionSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final releasesAsync = ref.watch(releasesProvider);
    final selectedVersion = ref.watch(
      flashingControllerProvider.select((s) => s.selectedVersion),
    );
    final selectedTarget = ref.watch(
      flashingControllerProvider.select((s) => s.selectedTarget),
    );
    final controller = ref.read(flashingControllerProvider.notifier);

    final cachedVersions = useState<List<String>>([]);

    Future<void> refreshCache() async {
      final cacheService = ref.read(firmwareCacheServiceProvider);
      final versions = await cacheService.getCachedVersions();
      // The selector is disposed when the screen switches to Backpack mode,
      // which can happen while the cache read is still pending.
      if (!context.mounted) return;
      cachedVersions.value = versions;
    }

    useEffect(() {
      refreshCache();
      return null;
    }, [releasesAsync.hasValue]);

    final supportedVersions = supportedVersionsFor(
      cachedVersions.value,
      selectedTarget,
    );

    // The version last preselected here, as opposed to picked by the pilot.
    final preselected = useRef<String?>(null);
    useEffect(() {
      final version = preselectVersion(
        // With nothing downloaded yet, flashing fetches the version itself.
        cachedVersions.value.isEmpty
            ? supportedVersionsFor(releasesAsync.value ?? [], selectedTarget)
            : supportedVersions,
        selected: selectedVersion,
        preselected: preselected.value,
      );
      if (version != selectedVersion) {
        preselected.value = version;
        // Defer update to avoid build cycle
        Future.microtask(() => controller.selectVersion(version));
      }
      return null;
    }, [releasesAsync.value, cachedVersions.value, selectedTarget]);

    if (cachedVersions.value.isEmpty && !releasesAsync.isLoading) {
      return OutlinedButton.icon(
        onPressed: () async {
          await context.push('/firmware_manager');
          await refreshCache();
        },
        icon: const Icon(Icons.download),
        label: Text(l10n.noFirmwareDownloadedButton),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          foregroundColor: Colors.orange,
          side: const BorderSide(color: Colors.orange),
        ),
      );
    }

    return releasesAsync.when(
      data: (_) {
        if (supportedVersions.isEmpty) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withAlpha(25),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.red.withAlpha(128)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Colors.red),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.hardwareRequiresVersion(
                          selectedTarget?.minVersion ?? '',
                        ),
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () async {
                    await context.push('/firmware_manager');
                    await refreshCache();
                  },
                  icon: const Icon(Icons.download),
                  label: Text(l10n.downloadCompatibleFirmwareButton),
                ),
              ],
            ),
          );
        }

        return DropdownButtonFormField<String>(
          decoration: InputDecoration(
            labelText: l10n.firmwareVersionLabel,
            border: const OutlineInputBorder(),
            helperText: l10n.firmwareVersionHelper,
          ),
          initialValue: supportedVersions.contains(selectedVersion)
              ? selectedVersion
              : null,
          items: supportedVersions.map((version) {
            return DropdownMenuItem(
              value: version,
              child: Row(
                children: [
                  Text(version),
                  const SizedBox(width: 8),
                  const Icon(Icons.offline_pin, size: 16, color: Colors.green),
                  const SizedBox(width: 4),
                  Text(
                    l10n.cachedBadge,
                    style: const TextStyle(fontSize: 12, color: Colors.green),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              controller.selectVersion(value);
            }
          },
        );
      },
      loading: () => const Center(child: LinearProgressIndicator()),
      error: (err, stack) => Text(
        l10n.errorLoadingVersions('$err'),
        style: const TextStyle(color: Colors.red),
      ),
    );
  }
}
