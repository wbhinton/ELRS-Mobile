import 'package:elrs_mobile/src/core/storage/persistence_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockSecureStorage extends Mock implements FlutterSecureStorage {}

// What flutter_secure_storage throws when the Keystore daemon fails
// (seen in Sentry: binder TRANSACTION_FAILED while generating the key).
final _keystoreError = PlatformException(
  code: 'Exception encountered',
  message: 'Failed to generate key pair.',
  details:
      'java.security.ProviderException: Failed to generate key pair.\n'
      'Caused by: android.security.KeyStoreException: System error '
      '(internal Keystore code: 4 message: In generate_key.',
);

void main() {
  late _MockSecureStorage secure;
  late PersistenceService persistence;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    secure = _MockSecureStorage();
    persistence = PersistenceService(
      await SharedPreferences.getInstance(),
      secure,
      keystoreRetryDelays: const [Duration.zero, Duration.zero, Duration.zero],
    );
  });

  test('a brief Keystore failure is retried and succeeds', () async {
    var calls = 0;
    when(() => secure.read(key: any(named: 'key'))).thenAnswer((_) async {
      if (++calls < 3) throw _keystoreError;
      return '[]';
    });

    expect(await persistence.getProfiles(), isEmpty);
    expect(calls, 3);
  });

  test(
    'a Keystore failure that persists is rethrown after the retries',
    () async {
      var calls = 0;
      when(() => secure.read(key: any(named: 'key'))).thenAnswer((_) async {
        calls++;
        throw _keystoreError;
      });

      await expectLater(persistence.getProfiles(), throwsA(_keystoreError));
      expect(calls, 4); // first try + 3 retries
    },
  );

  test('startup survives a Keystore that stays broken', () async {
    when(() => secure.checkUpgradeStatus()).thenThrow(_keystoreError);
    when(() => secure.read(key: any(named: 'key'))).thenThrow(_keystoreError);
    when(
      () => secure.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenThrow(_keystoreError);

    await persistence.runStartupMigrations();

    // Prefs-backed features keep working; device discovery needs these.
    await persistence.saveManualIp('10.0.0.1');
    expect(persistence.loadManualIp(), '10.0.0.1');
    // Secure reads still fail where they are made, so callers can retry.
    await expectLater(persistence.getProfiles(), throwsA(_keystoreError));
  });

  test('other errors are not retried', () async {
    var calls = 0;
    when(
      () => secure.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {
      calls++;
      throw PlatformException(code: 'other', message: 'Something else');
    });

    await expectLater(
      persistence.setBindPhrase('x'),
      throwsA(isA<PlatformException>()),
    );
    expect(calls, 1);
  });
}
