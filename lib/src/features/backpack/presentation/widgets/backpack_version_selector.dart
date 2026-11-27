import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../firmware_manager/presentation/firmware_manager_screen.dart';
import '../backpack_flash_controller.dart';
import '../backpack_releases_controller.dart';

/// Picks one of the cached Backpack releases, newest first, and keeps the flash
/// controller's selection pointing at one that exists. Nothing is downloaded
/// here: with no release cached it sends the pilot to the Firmware Manager's
/// Backpack tab.
class BackpackVersionSelector extends HookConsumerWidget {
  const BackpackVersionSelector({super.key, this.enabled = true});

  final bool enabled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final cached = ref.watch(
      backpackReleasesControllerProvider.select((s) => s.cachedVersions),
    );
    final selected = ref.watch(
      backpackFlashControllerProvider.select((s) => s.selectedVersion),
    );
    final releases = ref.read(backpackReleasesControllerProvider.notifier);
    final flash = ref.read(backpackFlashControllerProvider.notifier);

    final cacheRead = useState(false);

    Future<void> refreshCache() async {
      await releases.refreshCached();
      if (context.mounted) cacheRead.value = true;
    }

    useEffect(() {
      Future.microtask(refreshCache);
      return null;
    }, []);

    // Wait for the first cache read: until then an empty list means "unknown",
    // and a selection made earlier must not be thrown away.
    final cachedKey = cached.join('|');
    useEffect(() {
      if (!cacheRead.value) return null;
      if (cached.isNotEmpty && !cached.contains(selected)) {
        Future.microtask(() => flash.selectVersion(cached.first));
      } else if (cached.isEmpty && selected != null) {
        Future.microtask(() => flash.selectVersion(null));
      }
      return null;
    }, [cacheRead.value, cachedKey, selected]);

    if (cached.isEmpty) {
      if (!cacheRead.value) return const LinearProgressIndicator();
      return OutlinedButton.icon(
        onPressed: () async {
          await context.push('/firmware_manager?tab=$kBackpackTabQuery');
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

    return DropdownButtonFormField<String>(
      key: ValueKey('version-$selected-$cachedKey'),
      decoration: InputDecoration(
        labelText: l10n.firmwareVersionLabel,
        border: const OutlineInputBorder(),
        helperText: l10n.firmwareVersionHelper,
      ),
      initialValue: cached.contains(selected) ? selected : null,
      isExpanded: true,
      items: [
        for (final version in cached)
          DropdownMenuItem(
            value: version,
            child: Row(
              children: [
                Text(version),
                const SizedBox(width: 8),
                const Icon(Icons.offline_pin, size: 16, color: Colors.green),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    l10n.cachedBadge,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12, color: Colors.green),
                  ),
                ),
              ],
            ),
          ),
      ],
      onChanged: enabled
          ? (value) {
              if (value != null) flash.selectVersion(value);
            }
          : null,
    );
  }
}
