import 'dart:async';

import 'package:elrs_mobile/src/features/config/domain/runtime_config_model.dart';
import 'package:elrs_mobile/src/features/config/presentation/config_view_model.dart';
import 'package:elrs_mobile/src/features/flashing/data/targets_provider.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flashing_profile.dart';
import 'package:elrs_mobile/src/features/flashing/domain/target_definition.dart';
import 'package:elrs_mobile/src/features/flashing/presentation/flashing_controller.dart';
import 'package:elrs_mobile/src/features/flashing/utils/regulatory_domain.dart';
import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _dual = TargetDefinition(
  vendor: 'RadioMaster',
  name: 'RadioMaster XR1 Nano Dual Band RX',
  frequencyType: 'Dual Band',
  config: {'product_name': 'RadioMaster XR1 Nano Dual Band RX'},
);
const _rx2400 = TargetDefinition(
  vendor: 'RadioMaster',
  name: 'RadioMaster RP1 2.4GHz RX',
  frequencyType: '2.4GHz',
  config: {'product_name': 'RadioMaster RP1 2.4GHz RX'},
);
const _rx900 = TargetDefinition(
  vendor: 'BetaFPV',
  name: 'BetaFPV SuperD 900MHz RX',
  frequencyType: '900MHz',
  config: {'product_name': 'BETAFPV SuperD 900MHz RX'},
);

const _eu868 = 2;
const _fcc915 = 1;

/// Settings kept in memory, so saving a choice needs no platform storage.
class _Settings extends SettingsController {
  @override
  SettingsState build() => const SettingsState(
    profiles: [FlashingProfile(id: 'p', name: 'P')],
    activeProfileId: 'p',
  );

  @override
  Future<void> updateActiveProfile(FlashingProfile updated) async {
    state = state.copyWith(profiles: [updated]);
  }
}

class _Device extends ConfigViewModel {
  @override
  FutureOr<RuntimeConfig?> build() => null;

  void connect(String productName, ElrsSettings settings) => state = AsyncData(
    RuntimeConfig(productName: productName, settings: settings),
  );
}

void main() {
  group('usesLbtBuild', () {
    test('dual band follows its own 2.4GHz region, not the sub-GHz domain', () {
      // The combination the store review asked for: 2.4GHz ISM with EU868.
      expect(
        usesLbtBuild(
          _dual,
          regulatoryDomain: _eu868,
          region2400: region2400Ism,
        ),
        isFalse,
      );
      expect(
        usesLbtBuild(
          _dual,
          regulatoryDomain: _fcc915,
          region2400: region2400Lbt,
        ),
        isTrue,
      );
    });

    test('2.4GHz-only and sub-GHz-only targets are unchanged', () {
      expect(
        usesLbtBuild(_rx2400, regulatoryDomain: 1, region2400: region2400Ism),
        isTrue,
      );
      expect(
        usesLbtBuild(_rx2400, regulatoryDomain: 0, region2400: region2400Lbt),
        isFalse,
      );
      expect(
        usesLbtBuild(_rx900, regulatoryDomain: _eu868, region2400: 1),
        isFalse,
      );
    });
  });

  group('dualBandRegion2400For', () {
    const profile = FlashingProfile(id: 'p', name: 'P');

    test('until picked, keeps the old rule: LBT with an EU sub-GHz domain', () {
      expect(
        dualBandRegion2400For(profile.copyWith(defaultDomain900: _eu868)),
        region2400Lbt,
      );
      expect(
        dualBandRegion2400For(profile.copyWith(defaultDomain900: 5)), // EU433
        region2400Lbt,
      );
      expect(
        dualBandRegion2400For(profile.copyWith(defaultDomain900: _fcc915)),
        region2400Ism,
      );
    });

    test("the pilot's choice wins once made", () {
      expect(
        dualBandRegion2400For(
          profile.copyWith(
            defaultDomain900: _eu868,
            dualBandRegion2400: region2400Ism,
          ),
        ),
        region2400Ism,
      );
    });

    test('profiles saved before the setting existed still load', () {
      final old = FlashingProfile.fromJson({
        'id': 'p',
        'name': 'P',
        'defaultDomain900': _eu868,
      });
      expect(old.dualBandRegion2400, isNull);
      expect(dualBandRegion2400For(old), region2400Lbt);
    });
  });

  group('deviceDomainsFor', () {
    test('dual band reads both bands', () {
      final d = deviceDomainsFor(
        const ElrsSettings(regDomainLow: 'EU868', regDomainHigh: 'ISM2G4'),
        _dual,
      );
      expect(d.domain, _eu868);
      expect(d.region2400, region2400Ism);
    });

    test('single-band hardware fills the one dropdown', () {
      expect(
        deviceDomainsFor(
          const ElrsSettings(regDomainHigh: 'CE_LBT'),
          _rx2400,
        ).domain,
        region2400Lbt,
      );
      expect(
        deviceDomainsFor(
          const ElrsSettings(regDomainLow: 'FCC915'),
          _rx900,
        ).domain,
        _fcc915,
      );
      // Older firmware reports a single reg_domain.
      expect(
        deviceDomainsFor(
          const ElrsSettings(regDomain: 'ISM2G4'),
          _rx2400,
        ).domain,
        region2400Ism,
      );
    });

    test('reads the domains added in 3.4 and 4.2', () {
      for (final (code, index) in [
        ('US433', 6),
        ('US433W', 7),
        ('TH920', 8),
        ('BR915', 9),
      ]) {
        final settings = ElrsSettings(regDomainLow: code);
        expect(deviceDomainsFor(settings, _rx900).domain, index);
        expect(deviceDomainsFor(settings, _dual).domain, index);
      }
    });

    test('unknown or missing domains are left alone', () {
      final d = deviceDomainsFor(
        const ElrsSettings(regDomainLow: 'ZZ999', regDomainHigh: 'XYZ'),
        _dual,
      );
      expect(d.domain, isNull);
      expect(d.region2400, isNull);
      expect(deviceDomainsFor(const ElrsSettings(), _rx900).domain, isNull);
    });
  });

  group('domainMissingFrom', () {
    test('needs a firmware version that has the domain', () {
      const br915 = 9;
      const us433w = 7;
      expect(domainMissingFrom('4.1.0', _rx900, br915), SubGhzDomain.br915);
      expect(domainMissingFrom('4.1.0', _dual, br915), SubGhzDomain.br915);
      expect(domainMissingFrom('4.2.0-RC1', _rx900, br915), isNull);
      expect(domainMissingFrom('4.2.0', _rx900, br915), isNull);
      expect(domainMissingFrom('3.3.2', _rx900, us433w), SubGhzDomain.us433w);
      expect(domainMissingFrom('3.4.0', _rx900, us433w), isNull);
      expect(domainMissingFrom('3.3.0', _rx900, _eu868), isNull);
      expect(domainMissingFrom(null, _rx900, br915), isNull);
    });

    test('never applies to 2.4GHz-only hardware', () {
      expect(domainMissingFrom('3.3.0', _rx2400, 9), isNull);
    });
  });

  group('prefill from the connected device', () {
    late ProviderContainer container;
    late _Device device;
    FlashingController controller() =>
        container.read(flashingControllerProvider.notifier);
    FlashingState state() => container.read(flashingControllerProvider);

    setUp(() async {
      container = ProviderContainer(
        overrides: [
          configViewModelProvider.overrideWith(_Device.new),
          settingsControllerProvider.overrideWith(_Settings.new),
          targetsProvider.overrideWith(
            (ref) async => const [_dual, _rx2400, _rx900],
          ),
        ],
      );
      addTearDown(container.dispose);
      container.listen(configViewModelProvider, (_, _) {});
      await container.read(configViewModelProvider.future);
      device = container.read(configViewModelProvider.notifier) as _Device;
    });

    test('an auto-filled dual-band target takes both of its domains', () async {
      device.connect(
        'RadioMaster XR1 Nano Dual Band RX',
        const ElrsSettings(regDomainLow: 'EU868', regDomainHigh: 'ISM2G4'),
      );
      await controller().autoSelectFromConnectedDevice();

      expect(state().selectedTarget, _dual);
      expect(state().regulatoryDomain, _eu868);
      expect(state().region2400, region2400Ism);
    });

    test('until picked, the 2.4GHz region follows the sub-GHz domain, '
        'then stays put', () async {
      controller().selectTarget(_dual);

      await controller().setRegulatoryDomain(_eu868);
      expect(state().region2400, region2400Lbt);

      await controller().setRegion2400(region2400Ism);
      await controller().setRegulatoryDomain(5); // EU433
      expect(state().region2400, region2400Ism);
    });

    test('a target picked by hand keeps the saved domains', () async {
      device.connect(
        'RadioMaster RP1 2.4GHz RX',
        const ElrsSettings(regDomainHigh: 'CE_LBT'),
      );
      controller().selectTarget(_rx2400);
      await controller().autoSelectFromConnectedDevice();

      expect(state().targetAutoSelected, isFalse);
      expect(state().regulatoryDomain, region2400Ism); // the profile default
    });

    test(
      'a domain the version lacks blocks the flash until one changes',
      () async {
        device.connect(
          'BETAFPV SuperD 900MHz RX',
          const ElrsSettings(regDomainLow: 'BR915'),
        );
        await controller().autoSelectFromConnectedDevice();
        expect(state().regulatoryDomain, SubGhzDomain.br915.index);

        Future<void> expectBlocked(Future<void> Function() action) async {
          controller().selectVersion('4.1.0');
          await action();
          expect(state().status, FlashingStatus.error);
          expect(
            state().error,
            isA<DomainNotInVersion>().having(
              (e) => e.domain,
              'domain',
              SubGhzDomain.br915,
            ),
          );
          controller().selectVersion('4.2.0');
          expect(state().error, isNull);
          expect(state().status, FlashingStatus.idle);
        }

        await expectBlocked(controller().flash);
        await expectBlocked(controller().forceUpdate);
        await expectBlocked(controller().downloadFirmware);
      },
    );
  });
}
