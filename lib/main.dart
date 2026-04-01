import 'package:flutter/material.dart';
import 'package:ambatysm/core/constants.dart';
import 'package:ambatysm/presentation/screens/splash_screen.dart'; 

void main() {
  runApp(const AmbatysmApp());
}

class AmbatysmApp extends StatelessWidget {
  const AmbatysmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ambatysm',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.dark,
        fontFamily: 'B612', 
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.dark,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(), 
    );
  }
}