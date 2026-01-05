import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'features/home/presentation/pages/home_page.dart';

void main() {
  runApp(const SoybloomApp());
}

class SoybloomApp extends StatelessWidget {
  const SoybloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soybloom ChiaRaisin Yogurt',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
