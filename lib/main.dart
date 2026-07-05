import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'shared/app_colors.dart';

void main() {
  runApp(const EmFocoApp());
}

class EmFocoApp extends StatelessWidget {
  const EmFocoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EmFoco',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundLight,
      ),
      home: const SplashScreen(),
    );
  }
}
