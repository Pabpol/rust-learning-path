import 'package:flutter/material.dart';
import 'package:memorise/features/alarms/data/alarm_platform_channel.dart';

/// Pantalla de prueba para el Sprint 0.
/// Permite programar una alarma de prueba y verificar el platform channel.
class AlarmPocScreen extends StatefulWidget {
  const AlarmPocScreen({super.key});

  @override
  State<AlarmPocScreen> createState() => _AlarmPocScreenState();
}

class _AlarmPocScreenState extends State<AlarmPocScreen> {
  String _status = 'Listo';

  Future<void> _scheduleIn10Seconds() async {
    final trigger = DateTime.now().add(const Duration(seconds: 10));
    setState(() => _status = 'Programando alarma...');
    try {
      await AlarmPlatformChannel.scheduleAlarm(id: 1, triggerAt: trigger);
      setState(() => _status = 'Alarma programada para ${trigger.toLocal()}');
    } on Exception catch (e) {
      setState(() => _status = 'Error: $e');
    }
  }

  Future<void> _cancelAlarm() async {
    setState(() => _status = 'Cancelando...');
    try {
      await AlarmPlatformChannel.cancelAlarm(id: 1);
      setState(() => _status = 'Alarma cancelada');
    } on Exception catch (e) {
      setState(() => _status = 'Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sprint 0 — PoC Alarma')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _status,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _scheduleIn10Seconds,
              child: const Text('Programar alarma en 10 segundos'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _cancelAlarm,
              child: const Text('Cancelar alarma'),
            ),
          ],
        ),
      ),
    );
  }
}
