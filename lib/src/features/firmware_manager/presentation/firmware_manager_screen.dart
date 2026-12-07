import 'package:material_ui/material_ui.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../backpack/presentation/backpack_releases_controller.dart';
import '../../backpack/presentation/widgets/backpack_firmware_tab.dart';
import 'firmware_manager_controller.dart';
import '../../settings/presentation/settings_controller.dart';
import 'widgets/cache_storage_header.dart';
import 'widgets/firmware_manager_error_strip.dart';
import 'widgets/firmware_version_row.dart';

/// Query value of `/firmware_manager?tab=` that opens the Backpack tab.
const kBackpackTabQuery = 'backpack';

class FirmwareManagerScreen extends HookConsumerWidget {
  const FirmwareManagerScreen({super.key, this.initialTab});

  /// `backpack` opens the Backpack tab; anything else opens RX/TX.
  final String? initialTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rxTxController = ref.read(firmwareManagerControllerProvider.notifier);
    final backpackController = ref.read(
      backpackReleasesControllerProvider.notifier,
    );
    final l10n = AppLocalizations.of(context)!;

    void reloadAll() {
      rxTxController.load();
      backpackController.load();
    }

    useEffect(() {
      Future.microtask(reloadAll);
      return null;
    }, []);

    return DefaultTabController(
      length: 2,
      initialIndex: initialTab == kBackpackTabQuery ? 1 : 0,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.firmwareManagerLabel),
          actions: [
            IconButton(icon: const Icon(Icons.refresh), onPressed: reloadAll),
          ],
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.flashModeRxTx),
              Tab(text: l10n.flashModeBackpack),
            ],
          ),
        ),
        body: const SafeArea(
          child: TabBarView(children: [_RxTxTab(), BackpackFirmwareTab()]),
        ),
      ),
    );
  }
}

class _RxTxTab extends ConsumerWidget {
  const _RxTxTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(firmwareManagerControllerProvider);
    final controller = ref.read(firmwareManagerControllerProvider.notifier);
    final limit = ref.watch(
      settingsControllerProvider.select((s) => s.maxCachedVersions),
    );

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
                  itemCount: state.availableVersions.length,
                  itemBuilder: (context, index) {
                    final version = state.availableVersions[index];
                    return FirmwareVersionRow(
                      version: version,
                      isCached: state.cachedVersions.contains(version),
                      progress: state.downloadProgress[version],
                      onDownload: () => controller.downloadVersion(version),
                      onDelete: () => controller.deleteVersion(version),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
