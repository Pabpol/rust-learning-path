package com.memorise.memorise

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import android.util.Log
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

private const val TAG = "AlarmPlugin"
private const val CHANNEL = "com.memorise/alarm"

class AlarmPlugin(private val context: Context) : MethodChannel.MethodCallHandler {

    companion object {
        fun register(context: Context, messenger: BinaryMessenger) {
            val channel = MethodChannel(messenger, CHANNEL)
            channel.setMethodCallHandler(AlarmPlugin(context))
        }
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "scheduleAlarm" -> {
                val id = call.argument<Int>("id") ?: return result.error("ARGS", "id requerido", null)
                val triggerAtMillis = call.argument<Long>("triggerAtMillis")
                    ?: return result.error("ARGS", "triggerAtMillis requerido", null)
                scheduleAlarm(id, triggerAtMillis)
                result.success(null)
            }
            "cancelAlarm" -> {
                val id = call.argument<Int>("id") ?: return result.error("ARGS", "id requerido", null)
                cancelAlarm(id)
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun scheduleAlarm(id: Int, triggerAtMillis: Long) {
        Log.d(TAG, "scheduleAlarm id=$id triggerAt=$triggerAtMillis")
        val manager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val intent = Intent(context, AlarmReceiver::class.java).apply {
            putExtra(AlarmReceiver.EXTRA_ALARM_ID, id)
        }
        val flags = PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        val pending = PendingIntent.getBroadcast(context, id, intent, flags)

        // setAlarmClock muestra el ícono de reloj en la barra de estado y
        // garantiza disparo exacto incluso en Doze mode.
        val info = AlarmManager.AlarmClockInfo(
            triggerAtMillis,
            pending, // intención que abre la app al tocar el ícono del reloj
        )
        manager.setAlarmClock(info, pending)
        Log.d(TAG, "AlarmManager.setAlarmClock programado")
    }

    private fun cancelAlarm(id: Int) {
        Log.d(TAG, "cancelAlarm id=$id")
        val manager = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val intent = Intent(context, AlarmReceiver::class.java)
        val flags = PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        val pending = PendingIntent.getBroadcast(context, id, intent, flags)
        manager.cancel(pending)
    }
}
