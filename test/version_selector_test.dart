import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/core/storage/firmware_cache_service.dart';
import 'package:elrs_mobile/src/features/flashing/data/releases_repository.dart';
import 'package:elrs_mobile/src/features/flashing/domain/target_definition.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flashing_controller.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/widgets/options_card.dart';
import 'package:elrs_mobile/src/features/flashing/utils/regulatory_domain.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flashing_profile.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class _Cache implements FirmwareCacheService {
  @override
  Future<List<String>> getCachedVersions() async => ['4.2.0-RC1', '4.1.0'];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Settings extends SettingsController {
  @override
  SettingsState build() => const SettingsState(
    profiles: [FlashingProfile(id: 'p', name: 'P')],
    activeProfileId: 'p',
  );

  @override
  Future<void> updateActiveProfile(FlashingProfile updated) async {}
}

const _lr2021 = TargetDefinition(
  vendor: 'GEPRC',
  name: 'LR20',
  platform: 'esp32-c3',
  frequencyType: 'Dual Band',
  minVersion: '4.2.0',
);
const _rx900 = TargetDefinition(
  vendor: 'BetaFPV',
  name: 'SuperD 900',
  platform: 'esp32',
  frequencyType: '900MHz',
);

void main() {
  testWidgets('preselects a version and offers only its domains', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final container = ProviderContainer(
      overrides: [
        firmwareCacheServiceProvider.overrideWithValue(_Cache()),
        releasesProvider.overrideWith((ref) async => ['4.2.0-RC1', '4.1.0']),
        settingsControllerProvider.overrideWith(_Settings.new),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(flashingControllerProvider.notifier);
    String? selected() =>
        container.read(flashingControllerProvider).selectedVersion;

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SingleChildScrollView(child: OptionsCard())),
        ),
      ),
    );
    controller.selectTarget(_rx900);
    await tester.pumpAndSettle();
    expect(selected(), '4.1.0');

    // Hardware that only 4.2 supports gets the release candidate; the next
    // target goes back to the final release.
    controller.selectTarget(_lr2021);
    await tester.pumpAndSettle();
    expect(selected(), '4.2.0-RC1');
    controller.selectTarget(_rx900);
    await tester.pumpAndSettle();
    expect(selected(), '4.1.0');

    // BR915 is not in 4.1.0: the field says so instead of hiding it.
    await controller.setRegulatoryDomain(SubGhzDomain.br915.index);
    await tester.pumpAndSettle();
    expect(find.textContaining('needs ExpressLRS 4.2.0'), findsOneWidget);
    expect(find.text('TH (920MHz)', skipOffstage: false), findsNothing);

    controller.selectVersion('4.2.0-RC1');
    await tester.pumpAndSettle();
    expect(selected(), '4.2.0-RC1');
    expect(find.textContaining('needs ExpressLRS 4.2.0'), findsNothing);
    expect(find.text('TH (920MHz)', skipOffstage: false), findsOneWidget);
  });
}
