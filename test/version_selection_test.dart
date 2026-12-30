import 'package:elrs_mobile/src/core/utils/version_utils.dart';
import 'package:elrs_mobile/src/features/flashing/data/release_index_repository.dart';
import 'package:elrs_mobile/src/features/flashing/data/releases_repository.dart';
import 'package:elrs_mobile/src/features/flashing/domain/target_definition.dart';
import 'package:elrs_mobile/src/features/flashing/utils/version_selection.dart';
import 'package:flutter_test/flutter_test.dart';

class _Store implements ReleaseIndexStore {
  @override
  Future<String?> load() async => null;

  @override
  Future<void> save(String json) async {}
}

const _lr2021 = TargetDefinition(
  vendor: 'GEPRC',
  name: 'LR20',
  platform: 'esp32-c3',
  minVersion: '4.2.0',
);
const _rp1 = TargetDefinition(
  vendor: 'RadioMaster',
  name: 'RP1',
  platform: 'esp8285',
  minVersion: '3.0.0',
);
const _stm32 = TargetDefinition(vendor: 'v', name: 'n', platform: 'stm32');

void main() {
  const newestFirst = [
    '4.2.0',
    '4.2.0-RC10',
    '4.2.0-RC2',
    '4.2.0-RC1',
    '4.1.0',
    '3.10.0',
    '3.6.4',
  ];

  test('a release candidate sorts below its final release', () {
    expect(
      newestFirst.reversed.toList()..sort((a, b) => compareVersions(b, a)),
      newestFirst,
    );
    expect(compareVersions('v4.2.0-RC1', '4.2.0-rc1'), 0);
  });

  test('a release candidate has what its final release introduces', () {
    expect(isVersionAtLeast('4.2.0-RC1', '4.2.0'), isTrue);
    expect(isVersionAtLeast('4.1.0', '4.2.0'), isFalse);
    expect(isVersionAtLeast('3.10.0', '3.9.0'), isTrue);
  });

  test('the release list is newest first whatever the index order', () async {
    final repository = ReleasesRepository(
      ReleaseIndexRepository(
        fetchLive: () async => {
          'tags': {
            '4.1.0': 'a',
            '4.2.0-RC1': 'b',
            '4.2.0': 'c',
            '3.2.1': 'd',
            '4.2.0-RC2': 'e',
          },
        },
        store: _Store(),
        loadBundled: () async => '{}',
      ),
    );
    expect(await repository.fetchVersions(), [
      '4.2.0',
      '4.2.0-RC2',
      '4.2.0-RC1',
      '4.1.0',
    ]);
  });

  test('versions are limited to what the target can run', () {
    const versions = ['3.6.4', '4.1.0', '4.2.0-RC1'];
    expect(supportedVersionsFor(versions, _lr2021), ['4.2.0-RC1']);
    expect(supportedVersionsFor(versions, _stm32), ['3.6.4']);
    expect(supportedVersionsFor(versions, null), versions.reversed);
  });

  group('preselectVersion', () {
    const downloaded = ['4.2.0-RC1', '4.1.0', '4.0.1'];

    test('prefers the newest final release', () {
      expect(
        preselectVersion(downloaded, selected: null, preselected: null),
        '4.1.0',
      );
    });

    test('uses a release candidate only when nothing else fits, and goes '
        'back for the next target', () {
      final forLr2021 = preselectVersion(
        supportedVersionsFor(downloaded, _lr2021),
        selected: '4.1.0',
        preselected: '4.1.0',
      );
      expect(forLr2021, '4.2.0-RC1');
      expect(
        preselectVersion(
          supportedVersionsFor(downloaded, _rp1),
          selected: forLr2021,
          preselected: forLr2021,
        ),
        '4.1.0',
      );
    });

    test('keeps what the pilot picked while it can be flashed', () {
      expect(
        preselectVersion(
          downloaded,
          selected: '4.2.0-RC1',
          preselected: '4.1.0',
        ),
        '4.2.0-RC1',
      );
      expect(
        preselectVersion(['4.1.0'], selected: '4.0.1', preselected: null),
        '4.1.0',
      );
    });
  });
}
