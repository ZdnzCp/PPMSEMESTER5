import 'package:flutter/material.dart';

/// Tema Material 3: seed terracotta, latar cream.
class AppTheme {
  static const terracotta = Color(0xFFB85C38);
  static const cream = Color(0xFFFAF3E3);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: terracotta),
        scaffoldBackgroundColor: cream,
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          scrolledUnderElevation: 0,
        ),
      );
}
