import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

part 'screen_wakelock.g.dart';

/// Keeps the screen on while a flash is running. A seam over the platform
/// plugin so controller tests don't need a platform channel.
abstract interface class ScreenWakelock {
  Future<void> enable();
  Future<void> disable();
}

class PlatformScreenWakelock implements ScreenWakelock {
  const PlatformScreenWakelock();

  @override
  Future<void> enable() => WakelockPlus.enable();

  @override
  Future<void> disable() => WakelockPlus.disable();
}

@Riverpod(keepAlive: true)
ScreenWakelock screenWakelock(Ref ref) => const PlatformScreenWakelock();
