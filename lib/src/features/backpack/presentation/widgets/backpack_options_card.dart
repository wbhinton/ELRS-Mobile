import 'package:elrs_mobile/src/localization/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/validation_utils.dart';
import '../../../flashing/domain/flashing_profile.dart';
import '../../../settings/presentation/settings_controller.dart';
import '../backpack_flash_controller.dart';
import 'backpack_version_selector.dart';

const _defaultWifiOnInterval = 60;

FlashingProfile _activeProfile(SettingsState settings) =>
    settings.profiles.firstWhere(
      (p) => p.id == settings.activeProfileId,
      orElse: () =>
          const FlashingProfile(id: 'default', name: 'Default Profile'),
    );

/// The profile and the credentials a Backpack is flashed with. The fields are
/// the same as the RX/TX options card minus the regulatory domain, and write
/// to the same active profile.
class BackpackOptionsCard extends ConsumerStatefulWidget {
  const BackpackOptionsCard({super.key, this.enabled = true});

  /// False while a flash is running, so the profile cannot change under it.
  final bool enabled;

  @override
  ConsumerState<BackpackOptionsCard> createState() =>
      _BackpackOptionsCardState();
}

class _BackpackOptionsCardState extends ConsumerState<BackpackOptionsCard> {
  late final TextEditingController _bindPhrase;
  late final TextEditingController _ssid;
  late final TextEditingController _password;
  late final TextEditingController _interval;

  bool _obscureBindPhrase = true;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    final profile = _activeProfile(ref.read(settingsControllerProvider));
    _bindPhrase = TextEditingController(text: profile.bindPhrase);
    _ssid = TextEditingController(text: profile.wifiSsid);
    _password = TextEditingController(text: profile.wifiPassword);
    _interval = TextEditingController(text: _intervalText(profile));
  }

  static String _intervalText(FlashingProfile profile) =>
      (profile.wifiOnInterval == 0
              ? _defaultWifiOnInterval
              : profile.wifiOnInterval)
          .toString();

  @override
  void dispose() {
    _bindPhrase.dispose();
    _ssid.dispose();
    _password.dispose();
    _interval.dispose();
    super.dispose();
  }

  Widget _savedTick(String field, String? autosaving) => autosaving == field
      ? const Padding(
          padding: EdgeInsets.only(right: 8.0),
          child: Icon(Icons.check_circle, color: Colors.green, size: 20),
        )
      : const SizedBox.shrink();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final enabled = widget.enabled;
    final controller = ref.read(backpackFlashControllerProvider.notifier);

    ref.listen(settingsControllerProvider.select((s) => s.activeProfileId), (
      previous,
      next,
    ) {
      if (previous == next) return;
      final profile = _activeProfile(ref.read(settingsControllerProvider));
      _bindPhrase.text = profile.bindPhrase;
      _ssid.text = profile.wifiSsid;
      _password.text = profile.wifiPassword;
      _interval.text = _intervalText(profile);
    });

    final autosaving = ref.watch(
      backpackFlashControllerProvider.select((s) => s.autosavingField),
    );
    final bindPhraseError = ref.watch(
      backpackFlashControllerProvider.select((s) => s.bindPhraseError),
    );
    final ssidError = ref.watch(
      backpackFlashControllerProvider.select((s) => s.wifiSsidError),
    );
    final passwordError = ref.watch(
      backpackFlashControllerProvider.select((s) => s.wifiPasswordError),
    );
    final settings = ref.watch(settingsControllerProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(Icons.settings),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.optionsTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              l10n.optionsSubtitle,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              key: ValueKey(settings.activeProfileId),
              initialValue: settings.activeProfileId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.flashingProfileLabel,
                icon: const Icon(Icons.account_circle),
              ),
              items: [
                for (final p in settings.profiles)
                  DropdownMenuItem(value: p.id, child: Text(p.name)),
              ],
              onChanged: enabled
                  ? (id) {
                      if (id != null) {
                        ref
                            .read(settingsControllerProvider.notifier)
                            .setActiveProfile(id);
                      }
                    }
                  : null,
            ),
            const SizedBox(height: 16),

            BackpackVersionSelector(enabled: enabled),
            const SizedBox(height: 16),

            TextFormField(
              controller: _bindPhrase,
              enabled: enabled,
              obscureText: _obscureBindPhrase,
              decoration: InputDecoration(
                labelText: l10n.bindingPhraseLabel,
                helperText: l10n.bindingPhraseHelper,
                errorText: bindPhraseError?.message(l10n),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _savedTick('bindPhrase', autosaving),
                    IconButton(
                      icon: Icon(
                        _obscureBindPhrase
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () => setState(
                        () => _obscureBindPhrase = !_obscureBindPhrase,
                      ),
                    ),
                  ],
                ),
              ),
              onChanged: controller.setBindPhrase,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _ssid,
              enabled: enabled,
              decoration: InputDecoration(
                labelText: l10n.networkSsidLabel,
                errorText: ssidError?.message(l10n),
                suffixIcon: autosaving == 'wifiSsid'
                    ? const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 20,
                      )
                    : null,
              ),
              onChanged: controller.setWifiSsid,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _password,
              enabled: enabled,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: l10n.wifiPasswordLabel,
                errorText: passwordError?.message(l10n),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _savedTick('wifiPassword', autosaving),
                    IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ],
                ),
              ),
              onChanged: controller.setWifiPassword,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _interval,
              enabled: enabled,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: l10n.wifiOnIntervalLabel,
                suffixIcon: autosaving == 'wifiOnInterval'
                    ? const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 20,
                      )
                    : null,
              ),
              onChanged: (value) => controller.setWifiOnInterval(
                int.tryParse(value) ?? _defaultWifiOnInterval,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
