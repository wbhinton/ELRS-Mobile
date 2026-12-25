final _ipv4 = RegExp(
  r'^(25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)'
  r'(\.(25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)){3}$',
);

/// Whether [value] is a complete dotted-quad IPv4 address, each octet 0-255
/// with no leading zeros.
bool isValidIpv4(String value) => _ipv4.hasMatch(value);
