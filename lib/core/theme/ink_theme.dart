import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../localization/app_strings.dart';

/// Colours come from one source: the ballpoint ink of the real signature
/// (#4A45C8) and the cool paper it was scanned on.
@immutable
class InkColors extends ThemeExtension<InkColors> {
  final Color paper;
  final Color sheet;
  final Color text;
  final Color soft;
  final Color line;
  final Color ink;
  final Color onInk;

  /// Part of the extension on purpose: every widget that reads the theme is
  /// rebuilt when the language changes too.
  final AppLanguage language;

  const InkColors({
    required this.paper,
    required this.sheet,
    required this.text,
    required this.soft,
    required this.line,
    required this.ink,
    required this.onInk,
    required this.language,
  });

  /// The colour that floods the page. Identical in both themes.
  static const Color flood = Color(0xFF2E27B4);
  static const Color dock = Color(0xFF17152F);

  factory InkColors.light(AppLanguage l) => InkColors(
    paper: const Color(0xFFEDEFF8),
    sheet: const Color(0xFFFFFFFF),
    text: const Color(0xFF16133A),
    soft: const Color(0xFF55537A),
    line: const Color(0x2616133A),
    ink: const Color(0xFF3F39C0),
    onInk: const Color(0xFFFFFFFF),
    language: l,
  );

  factory InkColors.dark(AppLanguage l) => InkColors(
    paper: const Color(0xFF0F0C2B),
    sheet: const Color(0xFF1A1642),
    text: const Color(0xFFEFEFFC),
    soft: const Color(0xFFABA8D0),
    line: const Color(0x33CFCBFF),
    ink: const Color(0xFF9A94FF),
    onInk: const Color(0xFF0F0C2B),
    language: l,
  );

  @override
  InkColors copyWith() => this;

  @override
  InkColors lerp(covariant InkColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return InkColors(
      paper: c(paper, other.paper),
      sheet: c(sheet, other.sheet),
      text: c(text, other.text),
      soft: c(soft, other.soft),
      line: c(line, other.line),
      ink: c(ink, other.ink),
      onInk: c(onInk, other.onInk),
      language: other.language,
    );
  }
}

ThemeData buildInkTheme({required bool dark, required AppLanguage language}) {
  final c = dark ? InkColors.dark(language) : InkColors.light(language);
  return ThemeData(
    brightness: dark ? Brightness.dark : Brightness.light,
    scaffoldBackgroundColor: c.paper,
    colorScheme: ColorScheme.fromSeed(
      seedColor: InkColors.flood,
      brightness: dark ? Brightness.dark : Brightness.light,
      primary: c.ink,
      surface: c.paper,
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    fontFamily: GoogleFonts.alexandria().fontFamily,
    extensions: [c],
  );
}

extension InkContext on BuildContext {
  InkColors get ink => Theme.of(this).extension<InkColors>()!;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  double get vw => MediaQuery.sizeOf(this).width;
  double get vh => MediaQuery.sizeOf(this).height;

  /// One column below this width.
  bool get compact => vw < 860;

  /// Full-screen scenes stack picture over text only when there is height for
  /// it; a phone on its side gets two columns.
  bool get stacked => compact && vh > vw * 0.8;
  double get gutter => (vw * 0.055).clamp(20.0, 104.0);
  bool get calm => MediaQuery.disableAnimationsOf(this);

  /// Alexandria covers Latin and Arabic with the same geometry, and its Latin
  /// matches the wordmark of the brand identity.
  TextStyle display(
    double size, {
    Color? color,
    FontWeight weight = FontWeight.w500,
  }) {
    final rtl = AppStrings.isRTL;
    return GoogleFonts.alexandria(
      fontSize: size,
      fontWeight: weight,
      height: rtl ? 1.4 : 1.1,
      // Letter-spacing would break the joins between Arabic letters.
      letterSpacing: rtl ? 0 : -0.02 * size,
      color: color ?? ink.text,
    );
  }

  TextStyle body({
    double size = 17,
    Color? color,
    FontWeight weight = FontWeight.w300,
    double? height,
  }) {
    return GoogleFonts.alexandria(
      // Reading text runs a little small; labels under 15 keep their size.
      fontSize: size > 15 ? size * 0.92 : size,
      fontWeight: weight,
      height: height ?? (AppStrings.isRTL ? 1.9 : 1.65),
      letterSpacing: 0,
      color: color ?? ink.soft,
    );
  }

  /// Fluid size between [min] and [max], driven by the viewport.
  double fluid(double factor, double min, double max) =>
      math.max(min, math.min(max, vw * factor));
}
