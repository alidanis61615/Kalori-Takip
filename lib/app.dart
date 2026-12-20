import 'package:flutter/material.dart';

import 'screens/home.dart';
import 'controllers/nutrition_controller.dart';
import 'theme.dart';

class CalorieApp extends StatelessWidget {
  const CalorieApp({super.key, this.controller});
  final NutritionController? controller;
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Kalori Takip',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF5F7F5),
      colorScheme: ColorScheme.fromSeed(seedColor: green),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF5F7F5),
        centerTitle: false,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: Color(0xFFF0F5F1),
      ),
    ),
    home: Home(controller: controller),
  );
}
