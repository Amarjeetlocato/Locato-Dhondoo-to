import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ThemeSettings { system, light, dark }

class ThemeNotifier extends Notifier<ThemeSettings> {
  @override
  ThemeSettings build() => ThemeSettings.system;

  void setTheme(ThemeSettings theme) {
    state = theme;
  }

  void toggleTheme() {
    if (state == ThemeSettings.light) {
      state = ThemeSettings.dark;
    } else {
      state = ThemeSettings.light;
    }
  }

  ThemeMode get themeMode {
    switch (state) {
      case ThemeSettings.light:
        return ThemeMode.light;
      case ThemeSettings.dark:
        return ThemeMode.dark;
      case ThemeSettings.system:
        return ThemeMode.system;
    }
  }
}

final themeProvider =
    NotifierProvider<ThemeNotifier, ThemeSettings>(ThemeNotifier.new);
