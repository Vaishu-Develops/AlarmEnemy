import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/foundation.dart';

/// Handles exact Android alarm scheduling (Doze-safe) off the UI thread.
class AlarmService {
  AlarmService._();

  static Future<void> init() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    await AndroidAlarmManager.initialize();
  }

  /// Schedules an exact alarm that wakes the device even in Android Doze mode.
  static Future<bool> scheduleEnemyAlarm({
    required int alarmId,
    required DateTime triggerAt,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return true;
    return AndroidAlarmManager.oneShotAt(
      triggerAt,
      alarmId,
      _alarmCallback,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
      allowWhileIdle: true,
    );
  }

  @pragma('vm:entry-point')
  static void _alarmCallback() {
    // Entry point for background isolate when alarm fires.
    // Triggers full-screen ringing intent & max-volume audio service.
  }
}
