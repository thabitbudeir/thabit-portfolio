import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app_scope.dart';
import 'core/ink/ink_field.dart';
import 'core/ink/ink_flood.dart';
import 'core/localization/app_strings.dart';
import 'core/theme/ink_theme.dart';
import 'pages/home/home_page.dart';
import 'services/visitor_counter_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Room for the screens of all projects, so none is decoded twice.
  PaintingBinding.instance.imageCache.maximumSizeBytes = 160 << 20;
  final prefs = await SharedPreferences.getInstance();
  final lang = prefs.getString('lang');
  AppStrings.setLanguage(
    AppLanguage.values.firstWhere(
      (l) => l.name == lang,
      orElse: () => AppLanguage.en,
    ),
  );
  await Future.wait([InkShapes.load(), InkFlood.warmUp(), _warmUpFonts()]);

  runApp(PortfolioApp(initialIsDark: prefs.getBool('isDark') ?? false));
}

/// Waits briefly for the typeface so the first frame is not re-laid out.
Future<void> _warmUpFonts() async {
  try {
    await GoogleFonts.pendingFonts([
      GoogleFonts.alexandria(fontWeight: FontWeight.w300),
      GoogleFonts.alexandria(fontWeight: FontWeight.w400),
      GoogleFonts.alexandria(fontWeight: FontWeight.w500),
      GoogleFonts.alexandria(fontWeight: FontWeight.w600),
    ]).timeout(const Duration(seconds: 3));
  } catch (_) {
    // Offline or slow: the system font is used until it arrives.
  }
}

class PortfolioApp extends StatefulWidget {
  final bool initialIsDark;
  const PortfolioApp({super.key, required this.initialIsDark});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late bool _isDark = widget.initialIsDark;

  @override
  void initState() {
    super.initState();
    // Counts the visit for the owner's dashboard; nothing is shown on the site.
    VisitorCounterService.fetchCount();
  }

  Future<void> _setDark(bool v) async {
    setState(() => _isDark = v);
    (await SharedPreferences.getInstance()).setBool('isDark', v);
  }

  Future<void> _setLanguage(AppLanguage l) async {
    setState(() => AppStrings.setLanguage(l));
    (await SharedPreferences.getInstance()).setString('lang', l.name);
  }

  @override
  Widget build(BuildContext context) {
    final language = AppStrings.currentLanguage;
    return AppScope(
      isDark: _isDark,
      language: language,
      setDark: _setDark,
      setLanguage: _setLanguage,
      child: MaterialApp(
        title: 'Thabit Budeir',
        debugShowCheckedModeBanner: false,
        theme: buildInkTheme(dark: _isDark, language: language),
        themeAnimationDuration: const Duration(milliseconds: 380),
        builder: (context, child) => Directionality(
          textDirection: AppStrings.isRTL
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
        home: const HomePage(),
      ),
    );
  }
}
