// Copyright (C) 2026  Weston Hinton [wbhinton@gmail.com]
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU General Public License for more details.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';

import 'core/theme/app_theme.dart';
import 'router.dart';
import 'core/networking/connectivity_service.dart';
import 'features/settings/presentation/settings_controller.dart';
import 'core/app_info.dart';
import 'core/l10n_delegates.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProviderScope(child: _AppContent());
  }
}

class _AppContent extends HookConsumerWidget {
  const _AppContent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    final lifecycleState = useAppLifecycleState();
    final appLocale = ref.watch(
      settingsControllerProvider.select((s) => s.appLocale),
    );

    // Clean up keyboard focus when the app drops into background to prevent ghost notifications
    useEffect(() {
      if (lifecycleState == AppLifecycleState.paused ||
          lifecycleState == AppLifecycleState.inactive) {
        FocusManager.instance.primaryFocus?.unfocus();
      }
      return null;
    }, [lifecycleState]);

    // Settings fail to load when iOS launches the app in the background while
    // the phone is locked; load them again once the user brings it forward.
    useEffect(() {
      if (lifecycleState == AppLifecycleState.resumed) {
        ref.read(settingsControllerProvider.notifier).retryLoadIfFailed();
      }
      return null;
    }, [lifecycleState]);

    // Application Startup
    useEffect(() {
      Future.microtask(() async {
        // Safe passively bind to WiFi
        await ref.read(connectivityServiceProvider.notifier).autoBindIfWiFi();
        // Load settings passively
        await ref.read(settingsControllerProvider.notifier).loadSettings();
      });
      return null;
    }, []);

    // Listen for network changes passively
    ref.listen(connectivityServiceProvider, (prev, next) {
      ref.read(connectivityServiceProvider.notifier).autoBindIfWiFi();
    });

    return MaterialApp.router(
      title: appName,
      theme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: resolveAppLocale,
      locale: appLocale != null ? Locale(appLocale) : null,
    );
  }
}
