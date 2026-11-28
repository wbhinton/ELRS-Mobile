import 'dart:async';

import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/features/backpack/application/backpack_flash_guards.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_target.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_flash_controller.dart';
import 'package:elrs_mobile/src/features/backpack/presentation/backpack_releases_controller.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/config/state/connected_backpack_provider.dart';
import 'package:elrs_mobile/src/features/flashing/data/releases_repository.dart';
import 'package:elrs_mobile/src/features/flashing/data/targets_provider.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_mode.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flashing_profile.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flashing_screen.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:elrs_mobile/src/localization/app_localizations_en.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' as riverpod;
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final _l10n = AppLocalizationsEn();

const _backpack = BackpackIdentity(
  ip: '10.0.0.1',
  kind: DeviceKind.txBackpack,
  target: 'ESP_TX_Backpack',
  productName: 'RadioMaster Zorro Backpack',
  source: DeviceIdentitySource.mdns,
);

class _Settings extends SettingsController {
  @override
  SettingsState build() => const SettingsState(
    profiles: [FlashingProfile(id: 'p', name: 'Main')],
    activeProfileId: 'p',
  );
}

class _NoRxTx extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;
}

class _RxTx extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => RuntimeConfig.fromJson({
    'product_name': 'Test RX',
    'target': 'Unified_ESP32_2400_RX',
    'version': '3.4.0',
  });
}

class _Cache extends FirmwareCacheService {
  @override
  Future<List<String>> getCachedVersions() async => const [];
}

class _FakeReleases extends BackpackReleasesController {
  @override
  BackpackReleasesState build() =>
      const BackpackReleasesState(cachedVersions: ['1.5.9']);

  @override
  Future<void> refreshCached() async {}
}

class _FakeBackpackFlash extends BackpackFlashController {
  _FakeBackpackFlash([this.initial = const BackpackFlashState()]);
  final BackpackFlashState initial;

  @override
  BackpackFlashState build() => initial;

  final calls = <String>[];

  void emit(BackpackFlashState next) => state = next;

  @override
  Future<void> selectVersion(String? version) async {
    state = state.copyWith(selectedVersion: version);
  }

  @override
  Future<void> forceFlash() async => calls.add('force');

  @override
  Future<void> confirmUnverifiedTarget() async => calls.add('confirm');

  @override
  Future<void> flash({
    bool force = false,
    bool targetConfirmed = false,
    bool ignoreMissingBindPhrase = false,
  }) async => calls.add('flash(ignoreBindPhrase: $ignoreMissingBindPhrase)');

  @override
  void resetStatus() {
    calls.add('reset');
    state = state.copyWith(
      status: BackpackFlashStatus.idle,
      pendingCheck: null,
      error: null,
    );
  }
}

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  ConfigViewModel Function() config = _NoRxTx.new,
  BackpackIdentity? backpack,
  BackpackFlashState flashState = const BackpackFlashState(),
}) async {
  tester.view.physicalSize = const Size(400, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  late ProviderContainer container;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        settingsControllerProvider.overrideWith(_Settings.new),
        configViewModelProvider.overrideWith(config),
        connectedBackpackProvider.overrideWithValue(backpack),
        firmwareCacheServiceProvider.overrideWith((ref) => _Cache()),
        releasesProvider.overrideWith((ref) async => <String>[]),
        targetsProvider.overrideWith((ref) async => []),
        backpackReleasesControllerProvider.overrideWith(_FakeReleases.new),
        backpackFlashControllerProvider.overrideWith(
          () => _FakeBackpackFlash(flashState),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            container = riverpod.ProviderScope.containerOf(context);
            return const FlashingScreen();
          },
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

ElevatedButton _flashButton(WidgetTester tester) =>
    tester.widget<ElevatedButton>(find.byType(ElevatedButton).last);

void main() {
  testWidgets('with nothing connected it shows the RX/TX form', (tester) async {
    await _pump(tester);

    expect(find.text(_l10n.flashModeRxTx), findsOneWidget);
    expect(find.text(_l10n.flashModeBackpack), findsOneWidget);
    expect(find.text(_l10n.regulatoryFrequencyLabel), findsOneWidget);
    expect(find.text(_l10n.backpackTypeLabel), findsNothing);
    expect(find.text(_l10n.backpackConnectHelpLink), findsNothing);
  });

  testWidgets('a connected Backpack opens the Backpack form', (tester) async {
    await _pump(tester, backpack: _backpack);

    expect(find.text(_l10n.backpackTypeLabel), findsOneWidget);
    expect(find.text(_l10n.deviceVendorLabel), findsOneWidget);
    expect(find.text(_l10n.deviceTargetLabel), findsOneWidget);
    expect(find.text(_l10n.bindingPhraseLabel), findsOneWidget);
    expect(find.text(_l10n.firmwareVersionLabel), findsOneWidget);

    // None of the RX/TX-only controls.
    expect(find.text(_l10n.regulatoryDomainLabel), findsNothing);
    expect(find.text(_l10n.regulatoryFrequencyLabel), findsNothing);
    expect(find.text(_l10n.downloadBinaryLabel.toUpperCase()), findsNothing);
    expect(find.byIcon(Icons.add), findsNothing);

    // Connected, so no connect help; nothing blocks FLASH.
    expect(find.text(_l10n.backpackConnectHelpLink), findsNothing);
    expect(find.text(_l10n.flashingButtonLabel.toUpperCase()), findsOneWidget);
  });

  testWidgets('the newest cached release is preselected', (tester) async {
    final container = await _pump(tester, backpack: _backpack);

    expect(
      container.read(backpackFlashControllerProvider).selectedVersion,
      '1.5.9',
    );
    expect(find.text('1.5.9'), findsOneWidget);
    expect(find.text(_l10n.cachedBadge), findsOneWidget);
  });

  testWidgets('the connect help shows only while no Backpack is connected', (
    tester,
  ) async {
    await _pump(tester);
    await tester.tap(find.text(_l10n.flashModeBackpack));
    await tester.pumpAndSettle();

    expect(
      find.text(_l10n.waitingForDeviceLabel.toUpperCase()),
      findsOneWidget,
    );
    expect(_flashButton(tester).onPressed, isNull);

    await tester.tap(find.text(_l10n.backpackConnectHelpLink));
    await tester.pumpAndSettle();
    expect(
      find.text(_l10n.backpackConnectTitle(_l10n.deviceKindTxBackpack)),
      findsOneWidget,
    );
  });

  testWidgets(
    'Backpack firmware on a connected RX/TX is blocked, with no Force',
    (tester) async {
      await _pump(tester, config: _RxTx.new);
      expect(find.text(_l10n.regulatoryFrequencyLabel), findsOneWidget);

      await tester.tap(find.text(_l10n.flashModeBackpack));
      await tester.pumpAndSettle();

      expect(find.text(_l10n.flashErrorBackpackFirmwareOnRxTx), findsOneWidget);
      expect(
        find.text(_l10n.flashingButtonLabel.toUpperCase()),
        findsOneWidget,
      );
      expect(_flashButton(tester).onPressed, isNull);
      expect(find.text(_l10n.forceFlashLabel.toUpperCase()), findsNothing);
    },
  );

  testWidgets('RX/TX firmware with a Backpack connected is blocked', (
    tester,
  ) async {
    await _pump(tester, backpack: _backpack);
    await tester.tap(find.text(_l10n.flashModeRxTx));
    await tester.pumpAndSettle();

    expect(
      find.text(
        _l10n.flashErrorRxTxFirmwareOnBackpack(_l10n.deviceKindTxBackpack),
      ),
      findsOneWidget,
    );
    expect(find.text(_l10n.flashingButtonLabel.toUpperCase()), findsOneWidget);
    expect(_flashButton(tester).onPressed, isNull);
  });

  testWidgets('the mode switch is disabled while a Backpack flash runs', (
    tester,
  ) async {
    await _pump(
      tester,
      backpack: _backpack,
      flashState: const BackpackFlashState(
        status: BackpackFlashStatus.uploading,
        progress: 0.7,
      ),
    );

    final selector = tester.widget<SegmentedButton<FlashMode>>(
      find.byType(SegmentedButton<FlashMode>),
    );
    expect(selector.onSelectionChanged, isNull);
    expect(
      find.text(_l10n.flashingStatusUploading.toUpperCase()),
      findsOneWidget,
    );
    expect(_flashButton(tester).onPressed, isNull);
  });

  testWidgets('vendors and products come from the selected kind only', (
    tester,
  ) async {
    BackpackTarget target(String vendor, DeviceKind kind, String product) =>
        BackpackTarget(
          vendorKey: vendor.toLowerCase(),
          vendorName: vendor,
          kind: kind,
          targetKey: product.toLowerCase(),
          productName: product,
          firmware: 'ESP_TX_Backpack',
          platform: 'esp8285',
          uploadMethods: const ['wifi'],
        );

    await _pump(
      tester,
      backpack: _backpack,
      flashState: BackpackFlashState(
        selectedVersion: '1.5.9',
        selectedVendor: 'RadioMaster',
        catalog: [
          target('RadioMaster', DeviceKind.txBackpack, 'Zorro Backpack'),
          target('RadioMaster', DeviceKind.vrxBackpack, 'Rapidfire'),
          target('Happymodel', DeviceKind.vrxBackpack, 'VRx Only Vendor'),
        ],
      ),
    );

    await tester.tap(
      find.widgetWithText(
        DropdownButtonFormField<String>,
        _l10n.deviceVendorLabel,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('RadioMaster'), findsWidgets);
    expect(find.text('Happymodel'), findsNothing);
    await tester.tap(find.text('RadioMaster').last);
    await tester.pumpAndSettle();

    await tester.tap(
      find.widgetWithText(
        DropdownButtonFormField<BackpackTarget>,
        _l10n.deviceTargetLabel,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Zorro Backpack'), findsOneWidget);
    expect(find.text('Rapidfire'), findsNothing);
  });

  testWidgets('the mode switch works when idle', (tester) async {
    await _pump(tester);
    final selector = tester.widget<SegmentedButton<FlashMode>>(
      find.byType(SegmentedButton<FlashMode>),
    );
    expect(selector.onSelectionChanged, isNotNull);
  });

  group('confirmation dialogs', () {
    const mismatch = TargetMismatch(
      deviceTarget: 'ESP_TX_Backpack',
      selectedFirmware: 'C3_TX_Backpack',
      selectedProduct: 'RadioMaster C3 Backpack',
    );
    const unverified = TargetUnverified(
      selectedFirmware: 'ESP_TX_Backpack',
      selectedProduct: 'RadioMaster Zorro Backpack',
    );

    Future<_FakeBackpackFlash> open(
      WidgetTester tester,
      BackpackFlashState state,
    ) async {
      final container = await _pump(tester, backpack: _backpack);
      final fake =
          container.read(backpackFlashControllerProvider.notifier)
              as _FakeBackpackFlash;
      fake.emit(state);
      await tester.pumpAndSettle();
      return fake;
    }

    testWidgets('a target mismatch offers Force Flash', (tester) async {
      final fake = await open(
        tester,
        const BackpackFlashState(
          status: BackpackFlashStatus.awaitingConfirmation,
          pendingCheck: mismatch,
        ),
      );

      expect(find.text(_l10n.targetMismatchTitle), findsOneWidget);
      await tester.tap(find.text(_l10n.forceFlashLabel.toUpperCase()));
      await tester.pumpAndSettle();
      expect(fake.calls, ['force']);
    });

    testWidgets('an unverified target offers Flash Anyway', (tester) async {
      final fake = await open(
        tester,
        const BackpackFlashState(
          status: BackpackFlashStatus.awaitingConfirmation,
          pendingCheck: unverified,
        ),
      );

      expect(find.text(_l10n.targetUnverifiedTitle), findsOneWidget);
      expect(find.text(_l10n.forceFlashLabel.toUpperCase()), findsNothing);
      await tester.tap(find.text(_l10n.flashAnywayLabel.toUpperCase()));
      await tester.pumpAndSettle();
      expect(fake.calls, ['confirm']);
    });

    testWidgets('cancelling resets the flash', (tester) async {
      final fake = await open(
        tester,
        const BackpackFlashState(
          status: BackpackFlashStatus.awaitingConfirmation,
          pendingCheck: unverified,
        ),
      );

      await tester.tap(find.text(_l10n.cancelLabel.toUpperCase()));
      await tester.pumpAndSettle();
      expect(fake.calls, ['reset']);
      expect(find.text(_l10n.targetUnverifiedTitle), findsNothing);
    });

    testWidgets('a missing binding phrase asks before proceeding', (
      tester,
    ) async {
      final fake = await open(
        tester,
        const BackpackFlashState(
          status: BackpackFlashStatus.error,
          error: NoBindPhrase(),
        ),
      );

      expect(find.text(_l10n.noBindPhraseTitle), findsOneWidget);
      await tester.tap(find.text(_l10n.proceedLabel.toUpperCase()));
      await tester.pumpAndSettle();
      expect(fake.calls, ['flash(ignoreBindPhrase: true)']);
    });

    testWidgets('an unconfirmed flash tells the pilot to reconnect', (
      tester,
    ) async {
      await open(
        tester,
        const BackpackFlashState(
          status: BackpackFlashStatus.error,
          error: FlashUnconfirmed('reset'),
        ),
      );

      expect(find.text(_l10n.backpackFlashErrorUnconfirmed), findsOneWidget);
      expect(find.text(_l10n.flashErrorUnconfirmed), findsNothing);
    });
  });
}
