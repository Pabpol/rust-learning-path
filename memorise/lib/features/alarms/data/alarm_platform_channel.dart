import 'package:flutter/services.dart';

/// Abstracción del MethodChannel hacia el código nativo de alarma.
/// Android: AlarmManager + ForegroundService
/// iOS: AlarmKit (iOS 26+)
class AlarmPlatformChannel {
  static const _channel = MethodChannel('com.memorise/alarm');

  /// Programa una alarma con [id] para que suene en [triggerAt].
  /// Lanza [PlatformException] si el nativo no puede programarla.
  static Future<void> scheduleAlarm({
    required int id,
    required DateTime triggerAt,
  }) async {
    await _channel.invokeMethod<void>('scheduleAlarm', {
      'id': id,
      'triggerAtMillis': triggerAt.millisecondsSinceEpoch,
    });
  }

  /// Cancela la alarma con el [id] dado.
  static Future<void> cancelAlarm({required int id}) async {
    await _channel.invokeMethod<void>('cancelAlarm', {'id': id});
  }
}
