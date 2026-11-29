import 'package:elrs_mobile/src/features/backpack/application/backpack_flash_guards.dart';
import 'package:elrs_mobile/src/features/backpack/domain/backpack_target.dart';
import 'package:elrs_mobile/src/features/config/domain/device_identity.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flash_error.dart';
import 'package:flutter_test/flutter_test.dart';

const _target = BackpackTarget(
  vendorKey: 'radiomaster',
  vendorName: 'RadioMaster',
  kind: DeviceKind.txBackpack,
  targetKey: 'zorro_backpack',
  productName: 'RadioMaster Zorro Backpack',
  firmware: 'ESP_TX_Backpack',
  platform: 'esp8285',
  uploadMethods: ['wifi'],
);

const _esp32Target = BackpackTarget(
  vendorKey: 'radiomaster',
  vendorName: 'RadioMaster',
  kind: DeviceKind.txBackpack,
  targetKey: 'c3_backpack',
  productName: 'RadioMaster C3 Backpack',
  firmware: 'Radiomaster_C3_TX_Backpack_via_WIFI',
  platform: 'esp32-c3',
  uploadMethods: ['wifi'],
);

/// Another ESP8285 product with its own firmware target.
const _otherTarget = BackpackTarget(
  vendorKey: 'acme',
  vendorName: 'Acme',
  kind: DeviceKind.txBackpack,
  targetKey: 'other_backpack',
  productName: 'Acme Other Backpack',
  firmware: 'ESP_TX_Backpack_Other',
  platform: 'esp8285',
  uploadMethods: ['wifi'],
);

BackpackIdentity _backpack({
  DeviceKind? kind = DeviceKind.txBackpack,
  String? target = 'ESP_TX_Backpack',
}) => BackpackIdentity(
  ip: '10.0.0.1',
  kind: kind,
  target: target,
  source: DeviceIdentitySource.mdns,
);

BackpackPreflight _evaluate({
  DeviceKind selectedKind = DeviceKind.txBackpack,
  BackpackTarget? target = _target,
  String? version = '1.5.9',
  BackpackIdentity? backpack,
  bool useDefaultBackpack = true,
  bool rxTxConnected = false,
  bool isCached = true,
  String bindPhrase = 'phrase',
  bool ignoreMissingBindPhrase = false,
  bool force = false,
  bool targetConfirmed = false,
}) => evaluateBackpackPreflight(
  selectedKind: selectedKind,
  target: target,
  version: version,
  backpack: useDefaultBackpack ? (backpack ?? _backpack()) : backpack,
  rxTxConnected: rxTxConnected,
  catalog: const [_target, _esp32Target, _otherTarget],
  isCached: isCached,
  bindPhrase: bindPhrase,
  ignoreMissingBindPhrase: ignoreMissingBindPhrase,
  force: force,
  targetConfirmed: targetConfirmed,
);

FlashError _blockedWith(BackpackPreflight result) =>
    (result as PreflightBlocked).error;

void main() {
  group('evaluateBackpackPreflight, in order', () {
    test('no target selected', () {
      expect(_blockedWith(_evaluate(target: null)), isA<NoTargetSelected>());
    });

    test('no version selected', () {
      expect(_blockedWith(_evaluate(version: null)), isA<NoVersionSelected>());
    });

    test('an RX/TX on the network is a hard block, before everything else', () {
      final result = _evaluate(
        rxTxConnected: true,
        useDefaultBackpack: false,
        isCached: false,
        bindPhrase: '',
      );
      final error = _blockedWith(result) as WrongDeviceKind;
      expect(error.expected, DeviceKind.txBackpack);
      expect(error.found, DeviceKind.rxTx);
    });

    test('a Backpack of another known kind is a hard block', () {
      final error = _blockedWith(
        _evaluate(backpack: _backpack(kind: DeviceKind.vrxBackpack)),
      ) as WrongDeviceKind;
      expect(error.found, DeviceKind.vrxBackpack);
    });

    test('no Backpack connected', () {
      expect(
        _blockedWith(_evaluate(useDefaultBackpack: false)),
        isA<NoDeviceConnected>(),
      );
    });

    test('a different chip family is a hard block, even when forced', () {
      final result = _evaluate(target: _esp32Target, force: true);
      final error = _blockedWith(result) as ChipMismatch;
      expect(error.deviceChip, 'esp8285');
      expect(error.targetChip, 'esp32-c3');
    });

    test('a release that is not cached', () {
      final error = _blockedWith(_evaluate(isCached: false));
      expect(error, isA<OfflineMissingFiles>());
      expect((error as OfflineMissingFiles).duringFlash, isTrue);
    });

    test('an empty bind phrase asks first, until acknowledged', () {
      expect(_blockedWith(_evaluate(bindPhrase: '')), isA<NoBindPhrase>());
      expect(
        _evaluate(bindPhrase: '', ignoreMissingBindPhrase: true),
        isA<PreflightPass>(),
      );
    });

    test('a Backpack that reports no target needs confirmation', () {
      final result = _evaluate(backpack: _backpack(target: null));
      final check = (result as PreflightConfirm).check as TargetUnverified;
      expect(check.selectedFirmware, 'ESP_TX_Backpack');
      expect(check.selectedProduct, 'RadioMaster Zorro Backpack');
    });

    test('a different firmware target needs confirmation naming both', () {
      final result = _evaluate(
        backpack: _backpack(target: 'ESP_TX_Backpack_Other'),
      );
      final check = (result as PreflightConfirm).check as TargetMismatch;
      expect(check.deviceTarget, 'ESP_TX_Backpack_Other');
      expect(check.selectedFirmware, 'ESP_TX_Backpack');
      expect(check.reportedByDevice, isFalse);
    });

    test('a target name no product uses asks to confirm, naming it', () {
      // Factory firmware, e.g. a RadioMaster Pocket's stock Backpack.
      final result = _evaluate(
        backpack: _backpack(target: 'DUPLETX_TX_BACKPACK'),
      );
      final check = (result as PreflightConfirm).check as TargetUnverified;
      expect(check.reportedTarget, 'DUPLETX_TX_BACKPACK');
      expect(check.selectedProduct, 'RadioMaster Zorro Backpack');
    });

    test('a matching target passes with no prompt', () {
      final result = _evaluate();
      expect(
        (result as PreflightPass).targetCheck,
        BackpackTargetCheck.matched,
      );
    });
  });

  group('target check semantics', () {
    test('compares firmware case-insensitively', () {
      final result = _evaluate(backpack: _backpack(target: 'esp_tx_backpack'));
      expect(
        (result as PreflightPass).targetCheck,
        BackpackTargetCheck.matched,
      );
    });

    test('compares firmware, not product name', () {
      const sameBinaryOtherProduct = BackpackTarget(
        vendorKey: 'happymodel',
        vendorName: 'HappyModel',
        kind: DeviceKind.txBackpack,
        targetKey: 'es24tx_backpack',
        productName: 'HappyModel ES24TX Backpack',
        firmware: 'ESP_TX_Backpack',
        platform: 'esp8285',
        uploadMethods: ['wifi'],
      );
      final result = _evaluate(target: sameBinaryOtherProduct);
      expect(
        (result as PreflightPass).targetCheck,
        BackpackTargetCheck.matched,
      );
    });

    test('force skips the target prompt and is reported as forced', () {
      final result = _evaluate(
        backpack: _backpack(target: 'ESP_TX_Backpack_Other'),
        force: true,
      );
      expect((result as PreflightPass).targetCheck, BackpackTargetCheck.forced);
    });

    test('confirming an unverified target passes as unverified', () {
      final result = _evaluate(
        backpack: _backpack(target: null),
        targetConfirmed: true,
      );
      expect(
        (result as PreflightPass).targetCheck,
        BackpackTargetCheck.unverified,
      );
    });

    test('a Backpack that reported no type still passes the kind guard', () {
      final result = _evaluate(backpack: _backpack(kind: null));
      expect(result, isA<PreflightPass>());
    });
  });
}
