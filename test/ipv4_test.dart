import 'package:elrs_mobile/src/core/utils/ipv4.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('accepts every octet value in every position', () {
    for (var octet = 0; octet <= 255; octet++) {
      for (var position = 0; position < 4; position++) {
        final octets = ['10', '0', '0', '1']..[position] = '$octet';
        final ip = octets.join('.');
        expect(isValidIpv4(ip), isTrue, reason: ip);
      }
    }
  });

  test('rejects incomplete and malformed addresses', () {
    for (final ip in [
      '',
      '192.168.1',
      '192.168.1.',
      '192.168.1.1.',
      '192.168.1.1.1',
      '192.168.1.256',
      '192.168.1.300',
      '192.168.01.1',
      '192..1.1',
      'elrs_rx.local',
    ]) {
      expect(isValidIpv4(ip), isFalse, reason: ip);
    }
  });
}
