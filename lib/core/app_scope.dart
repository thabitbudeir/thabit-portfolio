import 'package:flutter/widgets.dart';

import 'localization/app_strings.dart';

/// Theme and language switches, reachable from anywhere below the app.
class AppScope extends InheritedWidget {
  final bool isDark;
  final AppLanguage language;
  final ValueChanged<bool> setDark;
  final ValueChanged<AppLanguage> setLanguage;

  const AppScope({
    super.key,
    required this.isDark,
    required this.language,
    required this.setDark,
    required this.setLanguage,
    required super.child,
  });

  static AppScope of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!;

  @override
  bool updateShouldNotify(AppScope old) =>
      old.isDark != isDark || old.language != language;
}
