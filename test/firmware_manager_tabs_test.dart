import 'dart:io';

import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_release.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_releases_controller.dart';
import 'package:elrs_mobile/src/features/firmware_manager/presentation/firmware_manager_controller.dart';
import 'package:elrs_mobile/src/features/firmware_manager/presentation/firmware_manager_error.dart';
import 'package:elrs_mobile/src/features/firmware_manager/presentation/firmware_manager_screen.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:elrs_mobile/src/localization/app_localizations_en.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' as riverpod;
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path/path.dart' as p;

final _l10n = AppLocalizationsEn();

class _Settings extends SettingsController {
  @override
  SettingsState build() => const SettingsState(maxCachedVersions: 2);
}

class _FakeRxTx extends FirmwareManagerController {
  _FakeRxTx(this.initial);
  final FirmwareManagerState initial;
  int loads = 0;
  final downloads = <String>[];

  @override
  FirmwareManagerState build() => initial;

  @override
  Future<void> load() async => loads++;

  @override
  Future<void> downloadVersion(String version) async => downloads.add(version);
}

class _FakeBackpack extends BackpackReleasesController {
  _FakeBackpack(this.initial);
  final BackpackReleasesState initial;
  int loads = 0;
  final downloads = <String>[];
  final deletes = <String>[];

  @override
  BackpackReleasesState build() => initial;

  @override
  Future<void> load() async => loads++;

  @override
  Future<void> download(String version) async => downloads.add(version);

  @override
  Future<void> delete(String version) async => deletes.add(version);
}

const _rxTxState = FirmwareManagerState(
  availableVersions: ['3.5.0', '3.4.0'],
  cachedVersions: ['3.5.0'],
  cacheSizeMb: 7.0,
);

const _backpackState = BackpackReleasesState(
  releases: [
    BackpackRelease(version: '1.5.9', hash: 'h9'),
    BackpackRelease(version: '1.5.8', hash: 'h8'),
  ],
  cachedVersions: ['1.5.8', '1.5.0'],
  cacheSizeMb: 2.0,
);

Future<({_FakeRxTx rxTx, _FakeBackpack backpack})> _pump(
  WidgetTester tester, {
  String? initialTab,
  FirmwareManagerState rxTxState = _rxTxState,
  BackpackReleasesState backpackState = _backpackState,
}) async {
  final rxTx = _FakeRxTx(rxTxState);
  final backpack = _FakeBackpack(backpackState);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        settingsControllerProvider.overrideWith(_Settings.new),
        firmwareManagerControllerProvider.overrideWith(() => rxTx),
        backpackReleasesControllerProvider.overrideWith(() => backpack),
      ],
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: FirmwareManagerScreen(initialTab: initialTab),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (rxTx: rxTx, backpack: backpack);
}

void main() {
  group('tabs', () {
    testWidgets('opens on RX/TX with its own count, size and versions', (
      tester,
    ) async {
      await _pump(tester);

      expect(find.text(_l10n.flashModeRxTx), findsOneWidget);
      expect(find.text(_l10n.flashModeBackpack), findsOneWidget);
      expect(find.text(_l10n.cachedVersionsOfLimit(1, 2)), findsOneWidget);
      expect(find.text(_l10n.storageUsedMb(7.0)), findsOneWidget);
      expect(find.text(_l10n.firmwareVersionTitle('3.5.0')), findsOneWidget);
      expect(find.text(_l10n.firmwareVersionTitle('1.5.9')), findsNothing);
    });

    testWidgets('the Backpack tab shows its own count, size and versions', (
      tester,
    ) async {
      await _pump(tester);

      await tester.tap(find.text(_l10n.flashModeBackpack));
      await tester.pumpAndSettle();

      expect(find.text(_l10n.cachedVersionsOfLimit(2, 2)), findsOneWidget);
      expect(find.text(_l10n.storageUsedMb(2.0)), findsOneWidget);
      expect(find.text(_l10n.firmwareVersionTitle('1.5.9')), findsOneWidget);
      expect(find.text(_l10n.firmwareVersionTitle('3.5.0')), findsNothing);
    });

    testWidgets('?tab=backpack opens the Backpack tab', (tester) async {
      await _pump(tester, initialTab: 'backpack');

      expect(find.text(_l10n.firmwareVersionTitle('1.5.9')), findsOneWidget);
      expect(find.text(_l10n.firmwareVersionTitle('3.5.0')), findsNothing);
    });

    testWidgets('any other tab value opens RX/TX', (tester) async {
      await _pump(tester, initialTab: 'rx');

      expect(find.text(_l10n.firmwareVersionTitle('3.5.0')), findsOneWidget);
    });

    testWidgets('offline, the Backpack tab lists the cached versions', (
      tester,
    ) async {
      await _pump(
        tester,
        initialTab: 'backpack',
        backpackState: const BackpackReleasesState(
          isOffline: true,
          cachedVersions: ['1.5.8'],
        ),
      );

      expect(find.text(_l10n.firmwareVersionTitle('1.5.8')), findsOneWidget);
      expect(find.text(_l10n.readyForOfflineUse), findsOneWidget);
    });
  });

  group('errors', () {
    testWidgets('a Backpack error stays on the Backpack tab', (tester) async {
      await _pump(
        tester,
        backpackState: _backpackState.copyWith(
          error: const FirmwareManagerError(FirmwareManagerErrorKind.cacheFull),
        ),
      );
      expect(find.text(_l10n.firmwareErrorCacheFull), findsNothing);

      await tester.tap(find.text(_l10n.flashModeBackpack));
      await tester.pumpAndSettle();

      expect(find.text(_l10n.firmwareErrorCacheFull), findsOneWidget);
    });

    testWidgets('an RX/TX error stays on the RX/TX tab', (tester) async {
      await _pump(
        tester,
        initialTab: 'backpack',
        rxTxState: _rxTxState.copyWith(
          error: const FirmwareManagerError(FirmwareManagerErrorKind.cacheFull),
        ),
      );
      expect(find.text(_l10n.firmwareErrorCacheFull), findsNothing);

      await tester.tap(find.text(_l10n.flashModeRxTx));
      await tester.pumpAndSettle();

      expect(find.text(_l10n.firmwareErrorCacheFull), findsOneWidget);
    });
  });

  group('actions', () {
    testWidgets('refresh reloads both tabs', (tester) async {
      final fakes = await _pump(tester);
      final rxTxLoads = fakes.rxTx.loads;
      final backpackLoads = fakes.backpack.loads;

      await tester.tap(find.byIcon(Icons.refresh));
      await tester.pumpAndSettle();

      expect(fakes.rxTx.loads, rxTxLoads + 1);
      expect(fakes.backpack.loads, backpackLoads + 1);
    });

    testWidgets(
      'Backpack rows download and delete through the Backpack controller',
      (tester) async {
        final fakes = await _pump(tester, initialTab: 'backpack');

        await tester.tap(find.byIcon(Icons.cloud_download));
        await tester.tap(find.byIcon(Icons.delete).first);

        expect(fakes.backpack.downloads, ['1.5.9']);
        expect(fakes.backpack.deletes, ['1.5.8']);
        expect(fakes.rxTx.downloads, isEmpty);
      },
    );

    testWidgets('an RX/TX row downloads through the RX/TX controller', (
      tester,
    ) async {
      final fakes = await _pump(tester);

      await tester.tap(find.byIcon(Icons.cloud_download));

      expect(fakes.rxTx.downloads, ['3.4.0']);
      expect(fakes.backpack.downloads, isEmpty);
    });
  });

  group('RX/TX storage share', () {
    test('a Backpack file never counts toward the RX/TX size', () async {
      final docs = await Directory.systemTemp.createTemp('fm_tabs_size');
      addTearDown(() => docs.delete(recursive: true));
      final cacheDir = Directory(p.join(docs.path, 'firmware_cache'))
        ..createSync();
      File(
        p.join(cacheDir.path, 'expresslrs_v3.5.0.zip'),
      ).writeAsBytesSync(List.filled(1024 * 1024, 1));
      File(
        p.join(cacheDir.path, 'backpack_v1.5.9.zip'),
      ).writeAsBytesSync(List.filled(3 * 1024 * 1024, 1));
      final container = riverpod.ProviderContainer(
        overrides: [
          firmwareCacheServiceProvider.overrideWithValue(
            FirmwareCacheService(documentsDir: docs),
          ),
          settingsControllerProvider.overrideWith(_Settings.new),
        ],
      );
      addTearDown(container.dispose);

      await container.read(firmwareManagerControllerProvider.notifier).load();

      expect(
        container.read(firmwareManagerControllerProvider).cacheSizeMb,
        closeTo(1.0, 0.01),
      );
    });
  });
}
