import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';

import '../flashing_controller.dart';
import '../../../../core/utils/validation_utils.dart';
import 'version_selector.dart';

import 'package:elrs_mobile/src/features/settings/presentation/settings_controller.dart';
import 'package:elrs_mobile/src/features/flashing/domain/flashing_profile.dart';

import '../../utils/regulatory_domain.dart';

class OptionsCard extends ConsumerStatefulWidget {
  const OptionsCard({super.key});

  @override
  ConsumerState<OptionsCard> createState() => _OptionsCardState();
}

class _OptionsCardState extends ConsumerState<OptionsCard> {
  late TextEditingController _bindPhraseController;
  late TextEditingController _wifiSsidController;
  late TextEditingController _wifiPasswordController;
  late TextEditingController _wifiOnIntervalController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(flashingControllerProvider);
    _bindPhraseController = TextEditingController(text: state.bindPhrase);
    _wifiSsidController = TextEditingController(text: state.wifiSsid);
    _wifiPasswordController = TextEditingController(text: state.wifiPassword);
    _wifiOnIntervalController = TextEditingController(
      text: state.wifiOnInterval.toString(),
    );
  }

  bool _obscureBindPhrase = true;
  bool _obscureWifiPassword = true;

  @override
  void dispose() {
    _bindPhraseController.dispose();
    _wifiSsidController.dispose();
    _wifiPasswordController.dispose();
    _wifiOnIntervalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Listen to settings changes to detect when the active profile switches
    ref.listen(settingsControllerProvider.select((s) => s.activeProfileId), (
      previous,
      next,
    ) {
      if (previous != next) {
        final settings = ref.read(settingsControllerProvider);
        final activeProfile = settings.profiles.firstWhere(
          (p) => p.id == next,
          orElse: () => FlashingProfile(id: 'default', name: 'Default Profile'),
        );
        _bindPhraseController.text = activeProfile.bindPhrase;
        _wifiSsidController.text = activeProfile.wifiSsid;
        _wifiPasswordController.text = activeProfile.wifiPassword;
        _wifiOnIntervalController.text =
            (activeProfile.wifiOnInterval == 0
                    ? 60
                    : activeProfile.wifiOnInterval)
                .toString();
      }
    });

    final autosavingField = ref.watch(
      flashingControllerProvider.select((s) => s.autosavingField),
    );
    final regulatoryDomain = ref.watch(
      flashingControllerProvider.select((s) => s.regulatoryDomain),
    );
    final region2400 = ref.watch(
      flashingControllerProvider.select((s) => s.region2400),
    );
    final target = ref.watch(
      flashingControllerProvider.select((s) => s.selectedTarget),
    );
    final bindPhraseError = ref.watch(
      flashingControllerProvider.select((s) => s.bindPhraseError),
    );
    final wifiSsidError = ref.watch(
      flashingControllerProvider.select((s) => s.wifiSsidError),
    );
    final wifiPasswordError = ref.watch(
      flashingControllerProvider.select((s) => s.wifiPasswordError),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: OrientationBuilder(
          builder: (context, orientation) {
            final headerContent = Column(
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
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: Colors.grey),
                ),
              ],
            );

            final formContent = Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Flashing Profile Selection & Action Row
                Consumer(
                  builder: (context, ref, child) {
                    final settings = ref.watch(settingsControllerProvider);
                    final activeId = settings.activeProfileId;
                    final profiles = settings.profiles;

                    return Row(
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
                                ref
                                    .read(settingsControllerProvider.notifier)
                                    .setActiveProfile(id);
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
                        if (profiles.length > 1)
                          IconButton(
                            icon: const Icon(Icons.delete_outline),
                            tooltip: l10n.deleteProfileTooltip,
                            onPressed: () => _showDeleteProfileDialog(
                              context,
                              ref,
                              activeId,
                              profiles,
                            ),
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Firmware Version
                const VersionSelector(),
                const SizedBox(height: 16),

                // Bind Phrase
                TextFormField(
                  controller: _bindPhraseController,
                  decoration: InputDecoration(
                    labelText: l10n.bindingPhraseLabel,
                    helperText: l10n.bindingPhraseHelper,
                    errorText: bindPhraseError?.message(l10n),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (autosavingField == 'bindPhrase')
                          const Padding(
                            padding: EdgeInsets.only(right: 8.0),
                            child: Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        IconButton(
                          icon: Icon(
                            _obscureBindPhrase
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureBindPhrase = !_obscureBindPhrase;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  onChanged: (value) => ref
                      .read(flashingControllerProvider.notifier)
                      .setBindPhrase(value),
                  obscureText: _obscureBindPhrase,
                ),
                const SizedBox(height: 16),

                // Wifi SSID
                TextFormField(
                  controller: _wifiSsidController,
                  decoration: InputDecoration(
                    labelText: l10n.networkSsidLabel,
                    errorText: wifiSsidError?.message(l10n),
                    suffixIcon: autosavingField == 'wifiSsid'
                        ? const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20,
                          )
                        : null,
                  ),
                  onChanged: (value) => ref
                      .read(flashingControllerProvider.notifier)
                      .setWifiSsid(value),
                ),
                const SizedBox(height: 16),

                // Wifi Password
                TextFormField(
                  controller: _wifiPasswordController,
                  decoration: InputDecoration(
                    labelText: l10n.wifiPasswordLabel,
                    errorText: wifiPasswordError?.message(l10n),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (autosavingField == 'wifiPassword')
                          const Padding(
                            padding: EdgeInsets.only(right: 8.0),
                            child: Icon(
                              Icons.check_circle,
                              color: Colors.green,
                              size: 20,
                            ),
                          ),
                        IconButton(
                          icon: Icon(
                            _obscureWifiPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscureWifiPassword = !_obscureWifiPassword;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  onChanged: (value) => ref
                      .read(flashingControllerProvider.notifier)
                      .setWifiPassword(value),
                  obscureText: _obscureWifiPassword,
                ),
                const SizedBox(height: 16),

                // Wifi On Interval
                TextFormField(
                  controller: _wifiOnIntervalController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wifiOnIntervalLabel,
                    suffixIcon: autosavingField == 'wifiOnInterval'
                        ? const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                            size: 20,
                          )
                        : null,
                  ),
                  onChanged: (value) {
                    final parsed = int.tryParse(value) ?? 60;
                    ref
                        .read(flashingControllerProvider.notifier)
                        .setWifiOnInterval(parsed);
                  },
                ),
                const SizedBox(height: 16),

                // Regulatory Domain
                Builder(
                  builder: (context) {
                    final is2G4Only =
                        target != null &&
                        target.is2400Mhz &&
                        !target.isDualBand;
                    int currentDomainId = regulatoryDomain;

                    if (is2G4Only && currentDomainId > 1) {
                      currentDomainId = 0;
                    }

                    final List<DropdownMenuItem<int>> domainItems = is2G4Only
                        ? [
                            DropdownMenuItem(
                              value: 0,
                              child: Text(l10n.regDomainIsm),
                            ),
                            DropdownMenuItem(
                              value: 1,
                              child: Text(l10n.regDomainEuLbt),
                            ),
                          ]
                        : [
                            DropdownMenuItem(
                              value: 0,
                              child: Text(l10n.regDomainAu915),
                            ),
                            DropdownMenuItem(
                              value: 1,
                              child: Text(l10n.regDomainFcc915),
                            ),
                            DropdownMenuItem(
                              value: 2,
                              child: Text(l10n.regDomainEu868),
                            ),
                            DropdownMenuItem(
                              value: 3,
                              child: Text(l10n.regDomainIn866),
                            ),
                            DropdownMenuItem(
                              value: 4,
                              child: Text(l10n.regDomainAu433),
                            ),
                            DropdownMenuItem(
                              value: 5,
                              child: Text(l10n.regDomainEu433),
                            ),
                            DropdownMenuItem(
                              value: 6,
                              child: Text(l10n.regDomainUs433),
                            ),
                          ];

                    final isDualBand = target?.isDualBand ?? false;
                    final domainDropdown = DropdownButtonFormField<int>(
                      key: ValueKey('${target?.name}_$currentDomainId'),
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: isDualBand
                            ? l10n.regulatoryDomainSubGhzLabel
                            : l10n.regulatoryDomainLabel,
                      ),
                      initialValue: currentDomainId,
                      items: domainItems,
                      onChanged: (value) {
                        if (value != null) {
                          ref
                              .read(flashingControllerProvider.notifier)
                              .setRegulatoryDomain(value);
                        }
                      },
                    );
                    if (!isDualBand) return domainDropdown;

                    // Dual-band hardware sets its 2.4GHz band separately: the
                    // firmware allows any combination, e.g. ISM with EU868.
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        domainDropdown,
                        const SizedBox(height: 16),
                        DropdownButtonFormField<int>(
                          key: ValueKey('${target?.name}_2400_$region2400'),
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: l10n.regulatoryDomain2400Label,
                          ),
                          initialValue: region2400 == region2400Lbt
                              ? region2400Lbt
                              : region2400Ism,
                          items: [
                            DropdownMenuItem(
                              value: region2400Ism,
                              child: Text(l10n.regDomainIsm),
                            ),
                            DropdownMenuItem(
                              value: region2400Lbt,
                              child: Text(l10n.regDomainEuLbt),
                            ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              ref
                                  .read(flashingControllerProvider.notifier)
                                  .setRegion2400(value);
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            );

            // LANDSCAPE SPLIT-SCREEN LAYOUT
            if (orientation == Orientation.landscape) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 1, child: headerContent),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 2,
                    child: SingleChildScrollView(child: formContent),
                  ),
                ],
              );
            }

            // STANDARD PORTRAIT LAYOUT
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                headerContent,
                const SizedBox(height: 16),
                formContent,
              ],
            );
          },
        ),
      ),
    );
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
              child: Text(l10n.addLabel),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteProfileDialog(
    BuildContext context,
    WidgetRef ref,
    String? activeId,
    List<FlashingProfile> profiles,
  ) {
    if (activeId == null) return;
    final activeProfile = profiles.cast<FlashingProfile?>().firstWhere(
      (p) => p?.id == activeId,
      orElse: () => null,
    );
    if (activeProfile == null) return;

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
                    .deleteProfile(activeId);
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
