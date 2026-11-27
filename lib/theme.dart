import 'package:flutter/material.dart';

/// Minimal Material 3 theme for the workshop app.
abstract final class AppTheme {
  static const _seed = Color(0xFF0B57D0);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: _seed),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: _seed, brightness: Brightness.dark),
  );
}
