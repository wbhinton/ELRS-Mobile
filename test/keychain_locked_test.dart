import 'package:elrs_mobile/src/core/storage/persistence_service.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

const _profilesJson =
    '[{"id":"p1","name":"Quad","bindPhrase":"my phrase","wifiSsid":"","wifiPassword":""}]';

// What the plugin throws when iOS denies Keychain access while locked.
final _locked = PlatformException(
  code: 'Unexpected security result code',
  message: 'Code: -25308, Message: User interaction is not allowed.',
  details: -25308,
);

void main() {
  late _MockSecureStorage secure;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    secure = _MockSecureStorage();
    when(
      () => secure.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});
  });

  group('migrateKeychainAccessibility', () {
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    Future<PersistenceService> service() async =>
        PersistenceService(await SharedPreferences.getInstance(), secure);

    test('rewrites stored items once on iOS', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      when(() => secure.read(key: any(named: 'key')))
          .thenAnswer((_) async => null);
      when(() => secure.read(key: 'flashing_profiles'))
          .thenAnswer((_) async => _profilesJson);
      when(() => secure.read(key: 'active_profile_id'))
          .thenAnswer((_) async => 'p1');

      final persistence = await service();
      await persistence.migrateKeychainAccessibility();

      verify(() => secure.write(key: 'flashing_profiles', value: _profilesJson))
          .called(1);
      verify(() => secure.write(key: 'active_profile_id', value: 'p1'))
          .called(1);
      // Absent items are not created.
      verifyNever(
        () => secure.write(
          key: 'flashing_bind_phrase',
          value: any(named: 'value'),
        ),
      );

      await persistence.migrateKeychainAccessibility();
      verifyNever(
        () => secure.write(
          key: any(named: 'key'),
          value: any(named: 'value'),
        ),
      );
    });

    test(
      'a locked Keychain leaves the migration for the next launch',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        when(() => secure.read(key: any(named: 'key'))).thenThrow(_locked);

        final persistence = await service();
        await expectLater(
          persistence.migrateKeychainAccessibility(),
          throwsA(_locked),
        );

        when(() => secure.read(key: any(named: 'key')))
            .thenAnswer((_) async => 'v');
        await persistence.migrateKeychainAccessibility();
        verify(
          () => secure.write(
            key: any(named: 'key'),
            value: 'v',
          ),
        ).called(5);
      },
    );

    test('does nothing on Android', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final persistence = await service();
      await persistence.migrateKeychainAccessibility();
      verifyZeroInteractions(secure);
    });
  });

  group('SettingsController', () {
    test('recovers on resume after a locked-Keychain launch', () async {
      PackageInfo.setMockInitialValues(
        appName: 'ELRS',
        packageName: 'elrs',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '',
      );
      when(() => secure.read(key: 'flashing_profiles'))
          .thenAnswer((_) async => _profilesJson);
      when(() => secure.read(key: 'active_profile_id'))
          .thenAnswer((_) async => 'p1');

      var builds = 0;
      var locked = true;
      final container = ProviderContainer(
        overrides: [
          persistenceServiceProvider.overrideWith((ref) async {
            builds++;
            if (locked) throw _locked;
            return PersistenceService(
              await SharedPreferences.getInstance(),
              secure,
            );
          }),
        ],
      );
      addTearDown(container.dispose);
      final controller = container.read(settingsControllerProvider.notifier);

      // Prewarmed launch: the load fails but does not throw.
      await controller.loadSettings();
      expect(container.read(settingsControllerProvider).isLoaded, isFalse);

      // The user unlocks and opens the app.
      locked = false;
      final buildsBefore = builds;
      await controller.retryLoadIfFailed();

      final settings = container.read(settingsControllerProvider);
      expect(settings.isLoaded, isTrue);
      expect(settings.globalBindPhrase, 'my phrase');
      expect(builds, greaterThan(buildsBefore));

      // Once loaded, resuming does not load again.
      final buildsAfter = builds;
      await controller.retryLoadIfFailed();
      expect(builds, buildsAfter);
    });

    test('concurrent loads share one attempt', () async {
      PackageInfo.setMockInitialValues(
        appName: 'ELRS',
        packageName: 'elrs',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '',
      );
      when(() => secure.read(key: any(named: 'key')))
          .thenAnswer((_) async => null);
      final container = ProviderContainer(
        overrides: [
          persistenceServiceProvider.overrideWith(
            (ref) async => PersistenceService(
              await SharedPreferences.getInstance(),
              secure,
            ),
          ),
        ],
      );
      addTearDown(container.dispose);
      final controller = container.read(settingsControllerProvider.notifier);

      final first = controller.loadSettings();
      expect(identical(controller.loadSettings(), first), isTrue);
      await first;
      expect(container.read(settingsControllerProvider).isLoaded, isTrue);
    });
  });
}
