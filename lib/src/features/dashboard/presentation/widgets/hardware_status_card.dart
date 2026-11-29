import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ip_address_keypad/ip_address_keypad.dart';
import 'package:elrs_mobile/src/localization/app_localizations.dart';
import '../../../config/domain/runtime_config_model.dart';
import '../../../config/domain/device_identity.dart';
import '../../../config/presentation/config_view_model.dart';
import '../../../config/state/connected_backpack_provider.dart';
import '../../../flashing/presentation/flashing_controller.dart';
import '../backpack_identity_line.dart';
import '../../../../core/networking/native_network_service.dart';
import 'connect_help_sheet.dart';

class HardwareStatusCard extends ConsumerWidget {
  const HardwareStatusCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configAsync = ref.watch(configViewModelProvider);
    final flashingState = ref.watch(flashingControllerProvider);
    final selectedTarget = flashingState.selectedTarget;

    final viewModel = ref.watch(configViewModelProvider.notifier);
    final manualIp = viewModel.manualIp;

    final backpack = ref.watch(connectedBackpackProvider);
    final isConnected =
        configAsync.hasValue && (configAsync.value != null || backpack != null);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: isConnected ? 8 : 2,
      shadowColor: isConnected ? Colors.teal.withValues(alpha: 0.5) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isConnected
            ? const BorderSide(color: Colors.cyan, width: 2)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _buildStateContent(
                      context,
                      ref,
                      configAsync,
                      selectedTarget,
                      backpack,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () => _showIpDialog(context, manualIp),
                  tooltip: AppLocalizations.of(context)!.manualConnectionLabel,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStateContent(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<RuntimeConfig?> configAsync,
    dynamic selectedTarget,
    BackpackIdentity? backpack,
  ) {
    if (configAsync.isLoading) {
      return Center(
        key: const ValueKey('searching'),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: RepaintBoundary(child: _PulsingRingIcon()),
        ),
      );
    }

    if (configAsync.hasValue && configAsync.value != null) {
      final config = configAsync.value!;

      final deviceProduct = config.effectiveProductName;
      final isMatched =
          selectedTarget != null &&
          deviceProduct != 'ELRS Device' &&
          selectedTarget.name == deviceProduct;

      final showMismatch =
          selectedTarget != null &&
          deviceProduct != 'ELRS Device' &&
          selectedTarget.name != deviceProduct;

      final domainLabel = config.regulatoryDomainLabel;

      return Row(
        key: const ValueKey('connected'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.teal.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_circle, size: 32, color: Colors.teal),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  deviceProduct == 'ELRS Device'
                      ? AppLocalizations.of(context)!.unknownDeviceName
                      : deviceProduct,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.connectedLabel(
                        config.activeIp ??
                            AppLocalizations.of(context)!.unknownIpLabel,
                      ),
                      style: const TextStyle(
                        color: Colors.teal,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (domainLabel != 'Unknown')
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: Colors.orange.withValues(alpha: 0.5),
                          ),
                        ),
                        child: Text(
                          domainLabel,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _InfoChip(
                      label: config.effectiveVersion,
                      icon: Icons.code,
                      color: Colors.blueGrey,
                    ),
                    _InfoChip(
                      label: config.effectiveTarget,
                      icon: Icons.track_changes,
                      color: Colors.indigo,
                    ),
                    if (showMismatch)
                      const _MatchStatusIndicator(isMatched: false)
                    else if (isMatched)
                      const _MatchStatusIndicator(isMatched: true),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (backpack != null) {
      return _buildBackpackContent(context, backpack);
    }

    // Disconnected / Failed state: offer the next step straight away.
    final l10n = AppLocalizations.of(context)!;
    final canOpenWifi = ref
        .watch(nativeNetworkServiceProvider)
        .canOpenWifiSettings;
    final manualIp = ref.read(configViewModelProvider.notifier).manualIp;
    return Column(
      key: const ValueKey('disconnected'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.wifi_off, size: 48, color: Colors.grey),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.noDeviceFoundLabel,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.noDeviceFoundHint,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TextButton.icon(
              onPressed: () {
                ref.read(configViewModelProvider.notifier).restartDiscovery();
              },
              icon: const Icon(Icons.refresh),
              label: Text(l10n.retryLabel),
            ),
            if (canOpenWifi)
              TextButton.icon(
                onPressed: () => openWifiSettings(context, ref),
                icon: const Icon(Icons.wifi),
                label: Text(l10n.wifiSettingsLabel),
              ),
            TextButton.icon(
              onPressed: () => _showIpDialog(context, manualIp),
              icon: const Icon(Icons.edit),
              label: Text(l10n.enterIpAddressLabel),
            ),
            TextButton.icon(
              onPressed: () => showConnectHelpSheet(
                context,
                onEnterIp: () => _showIpDialog(context, manualIp),
              ),
              icon: const Icon(Icons.help_outline),
              label: Text(l10n.connectHelpLink),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBackpackContent(
    BuildContext context,
    BackpackIdentity backpack,
  ) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      key: const ValueKey('backpack'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_circle, size: 32, color: Colors.teal),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                backpackIdentityLine(backpack, l10n),
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.connectedLabel(backpack.ip),
                style: const TextStyle(
                  color: Colors.teal,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showIpDialog(BuildContext context, String? currentIp) {
    showDialog(
      context: context,
      builder: (context) => _ManualIpDialog(initialIp: currentIp),
    );
  }
}

class _PulsingRingIcon extends StatefulWidget {
  @override
  _PulsingRingIconState createState() => _PulsingRingIconState();
}

class _PulsingRingIconState extends State<_PulsingRingIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: false);
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.5,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _fadeAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.teal.withValues(alpha: _fadeAnimation.value),
                    width: 3,
                  ),
                ),
              ),
            );
          },
        ),
        const Icon(Icons.wifi, size: 48, color: Colors.teal),
      ],
    );
  }
}

class _ManualIpDialog extends ConsumerStatefulWidget {
  final String? initialIp;

  const _ManualIpDialog({this.initialIp});

  @override
  ConsumerState<_ManualIpDialog> createState() => _ManualIpDialogState();
}

class _ManualIpDialogState extends ConsumerState<_ManualIpDialog> {
  String _ipAddress = '';
  bool _isValid = false;

  @override
  void initState() {
    super.initState();
    _ipAddress = widget.initialIp ?? '';
    _validate(_ipAddress);
  }

  void _validate(String value) {
    final regex = RegExp(r'^((25[1-5]|(2[1-4]|1\d|[1-9]|)\d)\.?\b){4}$');
    setState(() {
      _isValid = regex.hasMatch(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(AppLocalizations.of(context)!.manualIpOverrideLabel),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: IpAddressInput(
          initialValue: widget.initialIp,
          onCompleted: (val) {
            _ipAddress = val;
            _validate(val);
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(AppLocalizations.of(context)!.cancelLabel),
        ),
        ElevatedButton(
          onPressed: _isValid
              ? () {
                  ref
                      .read(configViewModelProvider.notifier)
                      .setManualIp(_ipAddress);
                  Navigator.pop(context);
                }
              : null,
          child: Text(AppLocalizations.of(context)!.connectLabel),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const _InfoChip({
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchStatusIndicator extends StatelessWidget {
  final bool isMatched;

  const _MatchStatusIndicator({required this.isMatched});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          isMatched ? Icons.check_circle : Icons.warning_amber_rounded,
          color: isMatched ? Colors.green : Colors.orange,
          size: 20,
        ),
        const SizedBox(width: 4),
        Text(
          isMatched
              ? AppLocalizations.of(context)!.matchedLabel
              : AppLocalizations.of(context)!.mismatchLabel,
          style: TextStyle(
            color: isMatched ? Colors.green : Colors.orange,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
