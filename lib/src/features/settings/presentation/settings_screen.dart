import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/presentation/responsive_layout.dart';
import 'settings_controller.dart';
import '../../app_update/application/app_update_service.dart';
import '../../app_update/presentation/update_dialog.dart';
import 'widgets/settings_master_detail.dart';
import '../../../core/utils/lua_export_utils.dart';
import '../../../core/utils/validation_utils.dart';
import '../../flashing/domain/flashing_profile.dart';

class SettingsScreen extends HookConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(settingsControllerProvider.notifier);
    final state = ref.watch(settingsControllerProvider);
    final showBindPhrase = useValueNotifier(false);
    final showWifiPassword = useValueNotifier(false);
    final l10n = AppLocalizations.of(context)!;

    useEffect(() {
      Future.microtask(() => controller.loadSettings());
      return null;
    }, []);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsLabel),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: l10n.languageOverrideLabel,
            onPressed: () =>
                _showLanguageSelectionDialog(context, state, controller),
          ),
        ],
      ),
      body: SafeArea(
        child: SettingsMasterDetail(
          masterBuilder: (context, selected, onSelected) => ListView(
            children: [
              _buildSidebarItem(
                context,
                icon: Icons.wifi_tethering,
                title: l10n.settingsCategoryProfilesNetwork,
                selected: selected == SettingsCategory.profiles,
                onTap: () => onSelected(SettingsCategory.profiles),
              ),
              _buildSidebarItem(
                context,
                icon: Icons.storage,
                title: l10n.settingsCategoryAppStorage,
                selected: selected == SettingsCategory.storage,
                onTap: () => onSelected(SettingsCategory.storage),
              ),
              _buildSidebarItem(
                context,
                icon: Icons.build,
                title: l10n.settingsCategoryAdvancedDebug,
                selected: selected == SettingsCategory.advanced,
                onTap: () => onSelected(SettingsCategory.advanced),
              ),
              _buildSidebarItem(
                context,
                icon: Icons.info_outline,
                title: l10n.settingsCategoryAboutLegal,
                selected: selected == SettingsCategory.about,
                onTap: () => onSelected(SettingsCategory.about),
              ),
            ],
          ),
          detailBuilder: (context, selected) {
            final isTablet = ResponsiveLayout.isTablet(context);

            if (!isTablet) {
              return ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  _buildProfilesCategory(
                    context,
                    state,
                    controller,
                    ref,
                    showBindPhrase,
                    showWifiPassword,
                  ),
                  const SizedBox(height: 16),
                  _buildStorageCategory(context, state, controller),
                  const SizedBox(height: 16),
                  _buildAdvancedCategory(context, state, controller, ref),
                  const SizedBox(height: 16),
                  _buildAboutCategory(context, ref, state),
                ],
              );
            }

            switch (selected) {
              case SettingsCategory.profiles:
                return ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32.0,
                    vertical: 8.0,
                  ),
                  children: [
                    _buildProfilesCategory(
                      context,
                      state,
                      controller,
                      ref,
                      showBindPhrase,
                      showWifiPassword,
                    ),
                  ],
                );
              case SettingsCategory.storage:
                return ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32.0,
                    vertical: 8.0,
                  ),
                  children: [_buildStorageCategory(context, state, controller)],
                );
              case SettingsCategory.advanced:
                return ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32.0,
                    vertical: 8.0,
                  ),
                  children: [
                    _buildAdvancedCategory(context, state, controller, ref),
                  ],
                );
              case SettingsCategory.about:
                return ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32.0,
                    vertical: 8.0,
                  ),
                  children: [_buildAboutCategory(context, ref, state)],
                );
            }
          },
        ),
      ),
    );
  }

  Widget _buildSidebarItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: selected ? Theme.of(context).colorScheme.primary : null,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          color: selected ? Theme.of(context).colorScheme.primary : null,
        ),
      ),
      selected: selected,
      onTap: onTap,
    );
  }

  void _showClearCacheDialog(
    BuildContext context,
    SettingsController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(l10n.clearFirmwareCacheTitle),
        ),
        content: Text(l10n.clearFirmwareCacheMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancelLabel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () {
              controller.clearCache();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.clearFirmwareCacheLabel)),
              );
            },
            child: Text(l10n.clearAllLabel),
          ),
        ],
      ),
    );
  }

  void _showPrivacyGuard(
    BuildContext context,
    SettingsState state,
    WidgetRef ref,
  ) {
    final descController = TextEditingController();
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(l10n.submitDebugReportTitle),
        ),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.submitDebugReportMessage),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: l10n.describeIssueHint,
                hintMaxLines: 3,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancelLabel),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: descController,
            builder: (context, value, child) {
              final isEnabled = value.text.trim().isNotEmpty;
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: isEnabled
                    ? () async {
                        final desc = descController.text.trim();
                        Navigator.pop(context);
                        _submitReport(context, state, desc, ref);
                      }
                    : null,
                child: Text(l10n.proceedLabel),
              );
            },
          ),
        ],
      ),
    );
  }

  void _submitReport(
    BuildContext context,
    SettingsState state,
    String description,
    WidgetRef ref,
  ) async {
    // Track whether user cancelled so we don't pop an already-popped dialog.
    var dialogDismissed = false;
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Row(
          children: [
            const CircularProgressIndicator(),
            const SizedBox(width: 20),
            Expanded(child: Text(l10n.submittingReportProgress)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              dialogDismissed = true;
              Navigator.pop(ctx);
            },
            child: Text(l10n.cancelLabel),
          ),
        ],
      ),
    );

    try {
      final id = await Sentry.captureMessage(
        description.isNotEmpty
            ? description
            : 'User Feedback: Manual Debug Report',
        level: SentryLevel.info,
        withScope: (scope) {
          scope.transaction = 'Manual Debug Report';
          scope.setTag('user-report', 'manual');
          scope.setTag('app.version', state.appVersion);
          scope.setTag('app.expert_mode', state.expertMode.toString());
          scope.setTag('app.domain_2400', state.defaultDomain2400.toString());
          scope.setTag('app.domain_900', state.defaultDomain900.toString());
          scope.setTag(
            'app.max_cached_versions',
            state.maxCachedVersions.toString(),
          );
          scope.setTag(
            'has_bind_phrase',
            state.globalBindPhrase.isNotEmpty.toString(),
          );
          scope.setTag(
            'has_wifi_ssid',
            state.homeWifiSsid.isNotEmpty.toString(),
          );
        },
      ).timeout(const Duration(seconds: 10));

      if (context.mounted && !dialogDismissed) {
        Navigator.of(context, rootNavigator: true).pop(); // Hide loading dialog

        final msg = id != SentryId.empty()
            ? l10n.debugReportSubmittedWithId(id.toString().substring(0, 8))
            : l10n.debugReportSubmitted;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 6),
          ),
        );
      }
    } catch (e) {
      if (context.mounted && !dialogDismissed) {
        Navigator.of(context, rootNavigator: true).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.debugReportFailed('$e')),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 6),
          ),
        );
      }
    }
  }

  Future<void> _exportLua(BuildContext context, LuaExport export) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      if (!await LuaExportUtils.save(export)) return;
      messenger.showSnackBar(switch (export) {
        LuaExport.package => SnackBar(
          content: Text(l10n.luaPackageSavedSnackbar),
          duration: const Duration(seconds: 10),
        ),
        LuaExport.legacy => SnackBar(
          content: Text(l10n.luaScriptSavedSnackbar),
        ),
      });
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.luaScriptSaveFailed('$e'))),
      );
    }
  }

  /// Regulatory domain codes, indexed by the stored domain value. Standard
  /// identifiers, identical in every language; the translated descriptive
  /// label is shown as the subtitle.
  static const _domainCodes2400 = ['ISM', 'EU CE LBT'];
  static const _domainCodes900 = [
    'AU915',
    'FCC915',
    'EU868',
    'IN866',
    'AU433',
    'EU433',
    'US433',
  ];

  String _getDomainLabel2400(AppLocalizations l10n, int value) =>
      switch (value) {
        0 => l10n.regDomainIsm,
        1 => l10n.regDomainEuLbt,
        _ => l10n.regDomainUnknown,
      };

  String _getDomainLabel900(AppLocalizations l10n, int value) =>
      switch (value) {
        0 => l10n.regDomainAu915,
        1 => l10n.regDomainFcc915,
        2 => l10n.regDomainEu868,
        3 => l10n.regDomainIn866,
        4 => l10n.regDomainAu433,
        5 => l10n.regDomainEu433,
        6 => l10n.regDomainUs433,
        _ => l10n.regDomainUnknown,
      };

  Widget _buildEditDialogTile(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required String currentValue,
    required Function(String) onSaved,
    bool isSecret = false,
    ValueNotifier<bool>? isVisibleNotifier,
    TextInputType? keyboardType,
    FieldValidationError? Function(SettingsState)? errorSelector,
  }) {
    final l10n = AppLocalizations.of(context)!;
    Widget buildTile(bool isVisible) {
      final subtitle = currentValue.isEmpty
          ? l10n.notSetLabel
          : (isSecret && !isVisible ? '••••••••' : currentValue);

      return ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSecret && isVisibleNotifier != null)
              IconButton(
                icon: Icon(
                  isVisible ? Icons.visibility : Icons.visibility_off,
                  size: 20,
                ),
                onPressed: () =>
                    isVisibleNotifier.value = !isVisibleNotifier.value,
              ),
            const Icon(Icons.edit, size: 20),
          ],
        ),
        onTap: () {
          ref.read(settingsControllerProvider.notifier).clearErrors();
          final textController = TextEditingController(text: currentValue);
          bool obscureText = isSecret && !isVisible;
          bool hasBeenEdited = false;

          showDialog(
            context: context,
            builder: (context) => Consumer(
              builder: (context, ref, child) {
                final settingsState = ref.watch(settingsControllerProvider);
                final errorText = hasBeenEdited
                    ? null
                    : errorSelector?.call(settingsState)?.message(l10n);

                return StatefulBuilder(
                  builder: (context, setState) => AlertDialog(
                    title: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(l10n.editFieldTitle(title)),
                    ),
                    scrollable: true,
                    content: TextField(
                      controller: textController,
                      obscureText: obscureText,
                      keyboardType: keyboardType,
                      onChanged: (val) {
                        if (!hasBeenEdited) {
                          setState(() {
                            hasBeenEdited = true;
                          });
                        }
                      },
                      decoration: InputDecoration(
                        hintText: l10n.enterFieldHint(title),
                        hintMaxLines: 2,
                        errorText: errorText,
                        suffixIcon: isSecret
                            ? IconButton(
                                icon: Icon(
                                  obscureText
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                              )
                            : null,
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(l10n.cancelLabel),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          hasBeenEdited = false;
                          onSaved(textController.text);
                          final updatedState = ref.read(
                            settingsControllerProvider,
                          );
                          final updatedError = errorSelector?.call(
                            updatedState,
                          );
                          if (updatedError == null) {
                            Navigator.pop(context);
                          }
                        },
                        child: Text(l10n.saveLabel),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      );
    }

    if (isSecret && isVisibleNotifier != null) {
      return ValueListenableBuilder<bool>(
        valueListenable: isVisibleNotifier,
        builder: (context, isVisible, child) => buildTile(isVisible),
      );
    }

    return buildTile(false);
  }

  /// Each language's name in its own script, in picker order. Deliberately
  /// not localised: users look for their own language by its native name.
  static const _languageNames = {
    'en': 'English',
    'de': 'Deutsch',
    'es': 'Español',
    'fr': 'Français',
    'ja': '日本語',
    'uk': 'Українська',
    'pt': 'Português',
    'it': 'Italiano',
    'pl': 'Polski',
    'ko': '한국어',
    'ru': 'Русский',
    'nl': 'Nederlands',
    'cs': 'Čeština',
    'th': 'ไทย',
    'sv': 'Svenska',
    'id': 'Bahasa Indonesia',
    'zh': '简体中文',
    'nb': 'Norsk',
  };

  String _getLocaleName(String code) =>
      _languageNames[code == 'no' ? 'nb' : code] ?? code;

  void _showLanguageSelectionDialog(
    BuildContext context,
    SettingsState state,
    SettingsController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final locales = <String?>[null, ..._languageNames.keys];

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.language),
            const SizedBox(width: 8),
            Expanded(child: Text(l10n.languageOverrideLabel)),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: locales.length,
            itemBuilder: (context, index) {
              final localeCode = locales[index];
              final isSelected = state.appLocale == localeCode;
              final title = localeCode == null
                  ? l10n.languageOverrideSystemDefault
                  : _getLocaleName(localeCode);

              return ListTile(
                title: Text(
                  title,
                  style: TextStyle(
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                trailing: isSelected
                    ? Icon(
                        Icons.check,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () {
                  controller.setAppLocale(localeCode);
                  Navigator.pop(ctx);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancelLabel),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilesCategory(
    BuildContext context,
    SettingsState state,
    SettingsController controller,
    WidgetRef ref,
    ValueNotifier<bool> showBindPhrase,
    ValueNotifier<bool> showWifiPassword,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final activeId = state.activeProfileId;
    final profiles = state.profiles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsCategoryProfilesNetwork,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        key: ValueKey(activeId),
                        initialValue: activeId,
                        decoration: InputDecoration(
                          labelText: l10n.flashingProfileLabel,
                          icon: const Icon(Icons.account_circle),
                        ),
                        items: profiles.map((p) {
                          return DropdownMenuItem<String>(
                            value: p.id,
                            child: Text(p.name),
                          );
                        }).toList(),
                        onChanged: (id) {
                          if (id != null) {
                            controller.setActiveProfile(id);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.add),
                      tooltip: l10n.addProfileTooltip,
                      onPressed: () => _showAddProfileDialog(context, ref),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: l10n.deleteProfileTooltip,
                      onPressed: profiles.length <= 1
                          ? null
                          : () {
                              final activeProfile = profiles.firstWhere(
                                (p) => p.id == activeId,
                              );
                              _showDeleteProfileDialog(
                                context,
                                ref,
                                activeProfile,
                              );
                            },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildEditDialogTile(
                  context,
                  ref,
                  title: l10n.globalBindingPhraseLabel,
                  currentValue: state.globalBindPhrase,
                  onSaved: (val) => controller.setGlobalBindPhrase(val),
                  isSecret: true,
                  isVisibleNotifier: showBindPhrase,
                  errorSelector: (s) => s.bindPhraseError,
                ),
                _buildEditDialogTile(
                  context,
                  ref,
                  title: l10n.homeWifiSsidLabel,
                  currentValue: state.homeWifiSsid,
                  onSaved: (val) => controller.setHomeWifiSsid(val),
                  errorSelector: (s) => s.wifiSsidError,
                ),
                _buildEditDialogTile(
                  context,
                  ref,
                  title: l10n.homeWifiPasswordLabel,
                  currentValue: state.homeWifiPassword,
                  onSaved: (val) => controller.setHomeWifiPassword(val),
                  isSecret: true,
                  isVisibleNotifier: showWifiPassword,
                  errorSelector: (s) => s.wifiPasswordError,
                ),
                _buildEditDialogTile(
                  context,
                  ref,
                  title: l10n.wifiOnIntervalLabel,
                  currentValue: state.wifiOnInterval.toString(),
                  keyboardType: TextInputType.number,
                  onSaved: (val) {
                    final parsed = int.tryParse(val) ?? 60;
                    controller.setWifiOnInterval(parsed);
                  },
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsSectionRegulatoryDefaults,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ListTile(
                  title: Text(l10n.default24GHzDomainLabel),
                  subtitle: Text(
                    _getDomainLabel2400(l10n, state.defaultDomain2400),
                  ),
                  trailing: DropdownButton<int>(
                    value: state.defaultDomain2400,
                    onChanged: (val) {
                      if (val != null) controller.setDefaultDomain2400(val);
                    },
                    items: [
                      for (final (i, code) in _domainCodes2400.indexed)
                        DropdownMenuItem(value: i, child: Text(code)),
                    ],
                  ),
                ),
                ListTile(
                  title: Text(l10n.defaultSubGHzDomainLabel),
                  subtitle: Text(
                    _getDomainLabel900(l10n, state.defaultDomain900),
                  ),
                  trailing: DropdownButton<int>(
                    value: state.defaultDomain900,
                    onChanged: (val) {
                      if (val != null) controller.setDefaultDomain900(val);
                    },
                    items: [
                      for (final (i, code) in _domainCodes900.indexed)
                        DropdownMenuItem(value: i, child: Text(code)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStorageCategory(
    BuildContext context,
    SettingsState state,
    SettingsController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsCategoryAppStorage,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ListTile(
                  title: Text(l10n.maxCachedVersionsLabel),
                  subtitle: Text(
                    l10n.maxCachedVersionsCount(state.maxCachedVersions),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: state.maxCachedVersions > 1
                            ? () => controller.setMaxCachedVersions(
                                state.maxCachedVersions - 1,
                              )
                            : null,
                      ),
                      Text(
                        '${state.maxCachedVersions}',
                        style: const TextStyle(fontSize: 18),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: state.maxCachedVersions < 10
                            ? () => controller.setMaxCachedVersions(
                                state.maxCachedVersions + 1,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
                ListTile(
                  title: Text(l10n.clearFirmwareCacheLabel),
                  subtitle: Text(l10n.deleteAllDownloadedFirmwareFilesLabel),
                  leading: const Icon(Icons.delete_sweep, color: Colors.red),
                  trailing: TextButton(
                    onPressed: () => _showClearCacheDialog(context, controller),
                    child: Text(
                      l10n.clearLabel,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                ),
                ListTile(
                  title: Text(l10n.manageCachedFirmwareLabel),
                  subtitle: Text(l10n.downloadOrDeleteOfflineFirmwareLabel),
                  leading: const Icon(Icons.sd_storage),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => context.push('/firmware_manager'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsSectionPreferences,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ListTile(
                  title: Text(l10n.languageOverrideLabel),
                  subtitle: Text(
                    state.appLocale == null
                        ? l10n.languageOverrideSystemDefault
                        : _getLocaleName(state.appLocale!),
                  ),
                  trailing: DropdownButton<String?>(
                    value: state.appLocale,
                    onChanged: (val) {
                      controller.setAppLocale(val);
                    },
                    items: [
                      DropdownMenuItem(
                        value: null,
                        child: Text(l10n.languageOverrideSystemDefault),
                      ),
                      for (final entry in _languageNames.entries)
                        DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        ),
                    ],
                  ),
                ),
                SwitchListTile(
                  title: Text(l10n.shareAnalyticsLabel),
                  subtitle: Text(l10n.shareAnalyticsSubtitle),
                  value: state.shareAnalytics,
                  onChanged: (val) => controller.setShareAnalytics(val),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAdvancedCategory(
    BuildContext context,
    SettingsState state,
    SettingsController controller,
    WidgetRef ref,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsSectionPowerTools,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: Text(l10n.expertModeLabel),
                  subtitle: Text(l10n.expertModeSubtitle),
                  value: state.expertMode,
                  onChanged: (val) => controller.toggleExpertMode(),
                ),
                if (state.expertMode) ...[
                  const Divider(),
                  ListTile(
                    title: Text(l10n.exportLuaPackageLabel),
                    subtitle: Text(l10n.exportLuaPackageSubtitle),
                    leading: const Icon(Icons.code, color: Colors.blue),
                    trailing: const Icon(Icons.save_alt),
                    onTap: () => _exportLua(context, LuaExport.package),
                  ),
                  ListTile(
                    title: Text(l10n.exportLegacyLuaLabel),
                    subtitle: Text(l10n.exportLegacyLuaSubtitle),
                    leading: const Icon(Icons.history, color: Colors.blue),
                    trailing: const Icon(Icons.save_alt),
                    onTap: () => _exportLua(context, LuaExport.legacy),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (state.expertMode) ...[
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.settingsSectionDiagnostics,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ListTile(
                    title: Text(l10n.submitDebugReportLabel),
                    subtitle: Text(l10n.submitDebugReportSubtitle),
                    leading: const Icon(Icons.bug_report, color: Colors.orange),
                    trailing: const Icon(Icons.send),
                    onTap: () => _showPrivacyGuard(context, state, ref),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildAboutCategory(
    BuildContext context,
    WidgetRef ref,
    SettingsState state,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsCategoryAboutLegal,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                ListTile(
                  title: Text(l10n.appVersionLabel),
                  subtitle: Text(state.appVersion),
                  leading: const Icon(Icons.info_outline),
                ),
                if (kIsDirectDistribution) const CheckForUpdatesTile(),
                ListTile(
                  title: Text(l10n.legalLicenseLabel),
                  subtitle: Text(l10n.standardDisclaimerAndGplv3Label),
                  leading: const Icon(Icons.gavel_outlined),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => context.push('/legal'),
                ),
                ListTile(
                  title: Text(l10n.supportDevelopmentLabel),
                  subtitle: Text(l10n.supportDevelopmentSubtitle),
                  leading: const Icon(Icons.coffee, color: Color(0xFFFF5E5B)),
                  trailing: const Icon(Icons.open_in_new, size: 16),
                  onTap: () => _launchUrl('https://ko-fi.com/H3E123WV0P'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _showAddProfileDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.addProfileTitle),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: l10n.profileNameHint),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancelLabel),
            ),
            ElevatedButton(
              onPressed: () {
                final name = controller.text.trim();
                if (name.isNotEmpty) {
                  ref
                      .read(settingsControllerProvider.notifier)
                      .createProfile(name);
                  Navigator.pop(context);
                }
              },
              child: Text(l10n.saveLabel),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteProfileDialog(
    BuildContext context,
    WidgetRef ref,
    FlashingProfile activeProfile,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.deleteProfileTitle),
          content: Text(l10n.deleteProfileMessage(activeProfile.name)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancelLabel),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              onPressed: () {
                ref
                    .read(settingsControllerProvider.notifier)
                    .deleteProfile(activeProfile.id);
                Navigator.pop(context);
              },
              child: Text(l10n.deleteLabel),
            ),
          ],
        );
      },
    );
  }
}

/// Manual update check for direct-download builds. Shows progress while the
/// check runs and ignores taps until it finishes, so dialogs never stack.
@visibleForTesting
class CheckForUpdatesTile extends HookConsumerWidget {
  const CheckForUpdatesTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final checking = useState(false);

    Future<void> check() async {
      checking.value = true;
      try {
        final service = await ref.read(appUpdateServiceProvider.future);
        final result = await service.checkForUpdate(manual: true);
        if (!context.mounted) return;
        checking.value = false;
        switch (result) {
          case UpdateAvailable():
            await showUpdateDialog(context, service, result);
          case NoUpdate():
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.updateUpToDateMessage)));
          case UpdateCheckFailed():
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.updateCheckFailedMessage)),
            );
        }
      } catch (e, st) {
        await Sentry.captureException(e, stackTrace: st);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.updateCheckFailedMessage)),
          );
        }
      } finally {
        if (context.mounted) checking.value = false;
      }
    }

    return ListTile(
      title: Text(l10n.checkForUpdatesLabel),
      leading: const Icon(Icons.system_update),
      trailing: checking.value
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : null,
      onTap: checking.value ? null : check,
    );
  }
}
