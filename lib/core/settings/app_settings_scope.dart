import 'package:flutter/material.dart';

class AppSettingsScope extends InheritedWidget {
  final Locale locale;
  final ThemeMode themeMode;
  final Future<void> Function(Locale locale) onLocaleChange;
  final Future<void> Function(ThemeMode themeMode) onThemeModeChange;

  const AppSettingsScope({
    super.key,
    required this.locale,
    required this.themeMode,
    required this.onLocaleChange,
    required this.onThemeModeChange,
    required super.child,
  });

  static AppSettingsScope of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<AppSettingsScope>();
    assert(scope != null, 'AppSettingsScope is missing above this context.');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppSettingsScope oldWidget) =>
      locale != oldWidget.locale || themeMode != oldWidget.themeMode;
}
