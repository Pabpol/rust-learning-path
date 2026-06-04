import 'package:flutter/material.dart';
import 'package:memorise/features/alarms/presentation/screens/alarm_poc_screen.dart';

class MemoRiseApp extends StatelessWidget {
  const MemoRiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MemoRise',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A73E8)),
        useMaterial3: true,
      ),
      home: const AlarmPocScreen(),
    );
  }
}
