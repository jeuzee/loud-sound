import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_provider.g.dart';

@riverpod
class Theme extends _$Theme {
  @override
  ThemeData build() => _customLightTheme();

  void toggleTheme() {
    state = state.brightness == Brightness.light ? _customDarkTheme() : _customLightTheme();
  }

  ThemeData _customLightTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: Colors.black, // Navbar icons and text
        secondary: Colors.pinkAccent, // Background color
        surface: Colors.grey[100]!, // Cards and overlays
        onPrimary: Colors.white, // Text on primary
        onSecondary: Colors.white, // General text color
        onSurface: Colors.black, // Text on cards and surfaces
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
        titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: Colors.black, fontSize: 16),
        bodyMedium: TextStyle(color: Colors.grey, fontSize: 14),
      ),
      iconTheme: const IconThemeData(color: Colors.black),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
      ),
    );
  }

  ThemeData _customDarkTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.black,
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
        primary: Colors.white, // Navbar icons and text
        secondary: Colors.pinkAccent, // Background color
        surface: Colors.black, // Cards and overlays
        onPrimary: Colors.black, // Text on primary
        onSecondary: Colors.white, // General text color
        onSurface: Colors.white, // Text on cards and surfaces
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: Colors.white, fontSize: 16),
        bodyMedium: TextStyle(color: Colors.grey, fontSize: 14),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.black,
      ),
    );
  }
}
