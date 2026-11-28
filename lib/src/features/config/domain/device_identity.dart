import 'dart:convert';
import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nsd/nsd.dart';

import 'runtime_config_model.dart';

part 'device_identity.freezed.dart';

/// The firmware family a discovered device runs.
///
/// Backpack kinds are data-driven: [mdnsType] is the TXT `type` value the
/// firmware advertises and [catalogKey] is the category key inside the release
/// `targets.json`.
enum DeviceKind {
  rxTx(null),
  txBackpack('txbp'),
  vrxBackpack('vrx'),
  timerBackpack('timer'),
  aatBackpack('aat');

  const DeviceKind(this._key);

  final String? _key;

  bool get isBackpack => this != DeviceKind.rxTx;

  /// mDNS TXT `type` / instance-prefix token. `null` for [rxTx], which
  /// advertises `rx` or `tx`.
  String? get mdnsType => _key;

  /// Category key in a Backpack release `targets.json`. `null` for [rxTx].
  String? get catalogKey => _key;
}

/// What a device announced over mDNS. Every field is advisory: absent or
/// malformed TXT data leaves the field `null` rather than failing discovery.
class MdnsDeviceRecord {
  const MdnsDeviceRecord({
    this.host,
    this.instanceName,
    this.kind,
    this.target,
    this.product,
    this.version,
  });

  final String? host;
  final String? instanceName;
  final DeviceKind? kind;
  final String? target;
  final String? product;
  final String? version;
}

final _instancePrefix = RegExp(
  r'^elrs_(txbp|vrx|timer|aat|rx|tx)(_|$)',
  caseSensitive: false,
);

DeviceKind? _kindFromToken(String token) {
  switch (token.toLowerCase()) {
    case 'rx':
    case 'tx':
      return DeviceKind.rxTx;
    default:
      for (final kind in DeviceKind.values) {
        if (kind.mdnsType == token.toLowerCase()) return kind;
      }
      return null;
  }
}

String? _txtValue(Map<String, List<int>?>? txt, String key) {
  final bytes = txt?[key];
  if (bytes == null || bytes.isEmpty) return null;
  final value = utf8.decode(bytes, allowMalformed: true).trim();
  return value.isEmpty ? null : value;
}

/// Builds an [MdnsDeviceRecord] from a resolved nsd [Service].
///
/// Kind comes from the TXT `type` value first, then from the instance-name
/// prefix (`elrs_txbp_<MAC>`), so `elrs_tx_` and `elrs_txbp_` stay distinct.
MdnsDeviceRecord mdnsDeviceRecordFrom(Service service) {
  final txt = service.txt;
  final name = service.name;

  final txtType = _txtValue(txt, 'type');
  var kind = txtType == null ? null : _kindFromToken(txtType);
  if (kind == null && name != null) {
    final match = _instancePrefix.firstMatch(name);
    if (match != null) kind = _kindFromToken(match.group(1)!);
  }

  final ipv4 = service.addresses
      ?.where((a) => a.type == InternetAddressType.IPv4)
      .map((a) => a.address)
      .firstOrNull;

  return MdnsDeviceRecord(
    host: ipv4 ?? service.host,
    instanceName: name,
    kind: kind,
    target: _txtValue(txt, 'target'),
    product: _txtValue(txt, 'product'),
    version: _txtValue(txt, 'version'),
  );
}

/// How a device was classified.
enum DeviceIdentitySource { mdns, http }

/// A Backpack reached over its hotspot or home network. [kind] is `null` when
/// the device did not report a type (e.g. classified from `/config` alone).
@freezed
abstract class BackpackIdentity with _$BackpackIdentity {
  const factory BackpackIdentity({
    required String ip,
    DeviceKind? kind,
    String? target,
    String? productName,
    String? version,
    required DeviceIdentitySource source,
  }) = _BackpackIdentity;
}

sealed class DeviceIdentity {
  const DeviceIdentity();
}

final class RxTxDevice extends DeviceIdentity {
  const RxTxDevice(this.config);
  final RuntimeConfig config;
}

final class BackpackDevice extends DeviceIdentity {
  const BackpackDevice(this.identity);
  final BackpackIdentity identity;
}

/// True when [json] is a Backpack `/config` reply: `{config: {ssid, mode,
/// product_name}}` with none of the RX/TX markers. RX/TX firmware always sends
/// top-level `options` (3.x) or `settings` (4.x) and a `config.uid`; the
/// Backpack never does.
bool isBackpackConfigResponse(Map<String, dynamic> json) {
  if (json.containsKey('options') || json.containsKey('settings')) return false;
  if (json.containsKey('product_name') || json.containsKey('target')) {
    return false;
  }
  final config = json['config'];
  if (config is! Map) return false;
  if (config.containsKey('uid')) return false;
  return config['ssid'] is String &&
      config['mode'] is String &&
      config['product_name'] is String;
}
