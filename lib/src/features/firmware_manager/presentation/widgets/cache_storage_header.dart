import 'package:material_ui/material_ui.dart';

import '../../../../localization/app_localizations.dart';

/// Cache usage for one firmware kind: size on disk, versions against the limit
/// and a bar that turns orange then red as the limit nears.
class CacheStorageHeader extends StatelessWidget {
  const CacheStorageHeader({
    super.key,
    required this.sizeMb,
    required this.count,
    required this.limit,
  });

  final double sizeMb;
  final int count;
  final int limit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final usagePercent = (count / limit).clamp(0.0, 1.0);
    Color barColor = Colors.blue;
    if (usagePercent >= 1.0) {
      barColor = Colors.red;
    } else if (usagePercent > 0.8) {
      barColor = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.storageUsedMb(sizeMb),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                l10n.cachedVersionsOfLimit(count, limit),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: count >= limit ? Colors.red : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: usagePercent,
            color: barColor,
            backgroundColor: Colors.grey.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}
