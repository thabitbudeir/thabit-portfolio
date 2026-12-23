import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:portofalio/core/localization/app_strings.dart';
import 'package:portofalio/data/models/project.dart';
import 'package:portofalio/data/models/skill.dart';
import 'package:portofalio/data/project_worlds.dart';
import 'package:portofalio/main.dart';
import 'package:portofalio/pages/home/home_page.dart';
import 'package:portofalio/pages/home/sections/work_section.dart';
import 'package:portofalio/core/widgets/pressable.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    GoogleFonts.config.allowRuntimeFetching = false;
    AppStrings.setLanguage(AppLanguage.en);
  });

  test('every project has a world, and skills point at real projects', () {
    final ids = ProjectData.projects.map((p) => p.id).toSet();
    for (final p in ProjectData.projects) {
      expect(ProjectWorld.of(p).shots, isNotEmpty);
    }
    for (final s in skills) {
      expect(ids.containsAll(s.projects), isTrue, reason: s.id);
    }
  });

  for (final (name, size) in [
    ('desktop', const Size(1440, 900)),
    ('phone', const Size(360, 640)),
    ('landscape phone', const Size(844, 390)),
  ]) {
    for (final lang in AppLanguage.values) {
      testWidgets('home scrolls end to end on $name in ${lang.name}', (
        tester,
      ) async {
        AppStrings.setLanguage(lang);
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        // Font files are not bundled with tests; layout is what matters here.
        final errors = <String>[];
        final old = FlutterError.onError;
        FlutterError.onError = (d) => errors.add(d.exceptionAsString());

        await tester.pumpWidget(const PortfolioApp(initialIsDark: false));
        await tester.pump(const Duration(milliseconds: 300));
        final titleFound = find.text(AppStrings.heroTitle).evaluate().length;

        final scroll = tester
            .state<ScrollableState>(
              find
                  .descendant(
                    of: find.byType(HomePage),
                    matching: find.byType(Scrollable),
                  )
                  .first,
            )
            .position;
        for (var y = 0.0; y < scroll.maxScrollExtent; y += size.height * 0.45) {
          scroll.jumpTo(y);
          await tester.pump(const Duration(milliseconds: 60));
        }
        scroll.jumpTo(scroll.maxScrollExtent);
        await tester.pump(const Duration(milliseconds: 60));
        final endFound = find.text(AppStrings.contactTitle).evaluate().length;
        await tester.pumpWidget(const SizedBox.shrink());
        FlutterError.onError = old;

        expect(titleFound, 1);
        expect(endFound, 1);
        expect(
          errors.where((e) => !e.contains('google_fonts')).toList(),
          isEmpty,
        );
      });
    }
  }

  for (final size in [const Size(1440, 900), const Size(390, 844)]) {
    testWidgets('the project index opens the chosen project at ${size.width}', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final errors = <String>[];
      final old = FlutterError.onError;
      FlutterError.onError = (d) => errors.add(d.exceptionAsString());
      await tester.pumpWidget(const PortfolioApp(initialIsDark: false));
      await tester.pump(const Duration(milliseconds: 300));

      Finder index(Project p) => find.descendant(
        of: find.byType(WorkSection),
        matching: find.byWidgetPredicate(
          (w) => w is Pressable && w.label == p.name.value,
        ),
      );
      final last = ProjectData.projects.last;
      final scroll = tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position;
      scroll.jumpTo(
        scroll.pixels +
            tester.getTopLeft(find.byType(WorkSection)).dy +
            size.height * 0.1,
      );
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tap(index(last));
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      final selected = tester.widget<Pressable>(index(last)).selected;
      final shown = find.text(last.description.value).evaluate().length;
      await tester.pumpWidget(const SizedBox.shrink());
      FlutterError.onError = old;

      expect(selected, isTrue);
      expect(shown, 1);
      expect(
        errors.where((e) => !e.contains('google_fonts')).toList(),
        isEmpty,
      );
    });
  }
}
