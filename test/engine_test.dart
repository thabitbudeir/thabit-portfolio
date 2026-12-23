import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portofalio/core/localization/app_strings.dart';
import 'package:portofalio/core/theme/ink_theme.dart';
import 'package:portofalio/pages/home/sections/engine_section.dart';

void main() {
  testWidgets('choosing "Urgent" moves the fastest bid to first place', (
    tester,
  ) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    AppStrings.setLanguage(AppLanguage.en);
    tester.view.physicalSize = const Size(1440, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final old = FlutterError.onError;
    FlutterError.onError = (_) {}; // missing font files only

    await tester.pumpWidget(
      MaterialApp(
        theme: buildInkTheme(dark: false, language: AppLanguage.en),
        home: const Scaffold(
          body: SingleChildScrollView(child: EngineSection()),
        ),
      ),
    );
    double y(String bid) => tester.getTopLeft(find.text(bid)).dy;
    final balanced = y('Barada') < y('Jasmine');

    await tester.tap(find.text('Urgent'));
    await tester.pumpAndSettle();
    final urgent = y('Jasmine') < y('Barada');
    FlutterError.onError = old;

    expect(balanced, isTrue);
    expect(urgent, isTrue);
  });
}
