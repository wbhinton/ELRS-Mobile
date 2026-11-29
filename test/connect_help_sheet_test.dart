import 'package:elrs_mobile/src/core/l10n_delegates.dart';
import 'package:elrs_mobile/src/core/networking/native_network_service.dart';
import 'package:elrs_mobile/src/features/dashboard/presentation/widgets/connect_help_sheet.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _FakeNetwork extends NativeNetworkService {
  _FakeNetwork({required this.canOpen});
  final bool canOpen;
  int opened = 0;

  @override
  bool get canOpenWifiSettings => canOpen;

  @override
  Future<bool> openWifiSettings() async {
    opened++;
    return true;
  }
}

Future<void> _pump(
  WidgetTester tester,
  _FakeNetwork network, {
  VoidCallback? onEnterIp,
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [nativeNetworkServiceProvider.overrideWithValue(network)],
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ConnectHelpSheet(onEnterIp: onEnterIp ?? () {})),
      ),
    ),
  );
}

void main() {
  testWidgets('lists every step and opens WiFi settings on Android', (
    tester,
  ) async {
    final network = _FakeNetwork(canOpen: true);
    await _pump(tester, network);
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    for (final step in connectHelpSteps(l10n)) {
      expect(find.text(step), findsOneWidget);
    }
    await tester.tap(find.text(l10n.wifiSettingsLabel));
    await tester.pump();
    expect(network.opened, 1);
  });

  testWidgets('hides the WiFi button where it cannot work (iOS)', (
    tester,
  ) async {
    await _pump(tester, _FakeNetwork(canOpen: false));
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    expect(find.text(l10n.wifiSettingsLabel), findsNothing);
    expect(find.text(l10n.enterIpAddressLabel), findsOneWidget);
  });

  testWidgets('Enter IP Address hands over to the IP dialog', (tester) async {
    var asked = 0;
    await _pump(tester, _FakeNetwork(canOpen: false), onEnterIp: () => asked++);
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    await tester.tap(find.text(l10n.enterIpAddressLabel));
    await tester.pumpAndSettle();
    expect(asked, 1);
  });
}
