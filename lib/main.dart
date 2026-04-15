import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/tasks/presentation/screens/home_screen.dart';

void main() {
  runApp(const LuminaTaskApp());
}

class LuminaTaskApp extends StatelessWidget {
  const LuminaTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lumina Task',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}