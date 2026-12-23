import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_scope.dart';
import '../../core/localization/app_strings.dart';
import '../../core/scroll/scroll_track.dart';
import '../../core/theme/ink_theme.dart';
import '../../core/utils/links.dart';
import '../../core/widgets/command_menu.dart';
import '../../core/widgets/dock.dart';
import '../../data/models/project.dart';
import '../case_study/case_study_page.dart';
import '../identity/identity_page.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/engine_section.dart';
import 'sections/identity_section.dart';
import 'sections/path_section.dart';
import 'sections/skills_section.dart';
import 'sections/stage_section.dart';
import 'sections/work_section.dart';
import 'summary_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = SmoothScrollController();
  final _active = ValueNotifier(-1);

  // In page order: work, engine, about, skills, path, contact.
  final _keys = List.generate(6, (_) => GlobalKey());

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_track);
  }

  @override
  void dispose() {
    _scroll.dispose();
    _active.dispose();
    super.dispose();
  }

  void _track() {
    final line = _scroll.offset + context.vh * 0.4;
    var at = -1;
    for (final (i, key) in _keys.indexed) {
      final c = key.currentContext;
      final top = c == null ? null : contentTopOf(c);
      if (top != null && top <= line) at = i;
    }
    if (at < 0 && _scroll.offset >= StageSection.floodedAt(context.vh) * 0.95) {
      at = 0;
    }
    _active.value = at;
  }

  void _to(double offset) {
    final target = offset.clamp(0.0, _scroll.position.maxScrollExtent);
    if (context.calm) {
      _scroll.jumpTo(target);
      return;
    }
    // Far jumps skip most of the distance instead of racing through scenes.
    final far = context.vh * 1.6;
    final d = target - _scroll.offset;
    if (d.abs() > far) _scroll.jumpTo(target - far * d.sign);
    _scroll.animateTo(
      target,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
    );
  }

  void _go(int i) {
    // The headline of the projects is the last frame of the opening scene.
    if (i == 0) return _to(StageSection.floodedAt(context.vh));
    final c = _keys[i].currentContext;
    final top = c == null ? null : contentTopOf(c);
    if (top != null) _to(top);
  }

  void _menu() {
    final app = AppScope.of(context);
    final center = MediaQuery.sizeOf(context).center(Offset.zero);
    final names = _names;
    const icons = [
      Icons.layers_outlined,
      Icons.tune_rounded,
      Icons.person_outline_rounded,
      Icons.construction_rounded,
      Icons.timeline_rounded,
      Icons.mail_outline_rounded,
    ];
    const words = [
      'work projects أعمال مشاريع',
      'try decision topsis engine محرك قرار',
      'about من أنا',
      'skills tools مهارات أدوات',
      'path experience certificates خبرة شهادات',
      'contact تواصل',
    ];
    showCommandMenu(context, [
      Command(Icons.home_outlined, AppStrings.navStart, () => _to(0)),
      for (var i = 0; i < names.length; i++)
        Command(icons[i], names[i], () => _go(i), words[i]),
      Command(
        Icons.badge_outlined,
        AppStrings.summary,
        () => showSummary(context),
        'recruiter summary ملخص',
      ),
      for (final p in ProjectData.projects)
        Command(
          Icons.article_outlined,
          '${p.name.value} (${AppStrings.readCase})',
          () => openCaseStudy(context, p, center),
          '${p.name.en} ${p.name.ar} ${p.technologies}',
        ),
      Command(
        Icons.gesture_rounded,
        AppStrings.identityOpen,
        () => openIdentity(context, center),
        'identity logo هوية شعار',
      ),
      Command(
        Icons.description_outlined,
        AppStrings.openCv,
        () => Links.open(context, Links.cv),
        'cv resume سيرة',
      ),
      Command(
        Icons.copy_rounded,
        AppStrings.copyEmail,
        () => Links.copyEmail(context),
        'email mail بريد',
      ),
      for (final l in AppLanguage.values)
        if (l != app.language)
          Command(
            Icons.translate_rounded,
            l.label,
            () => app.setLanguage(l),
            'language لغة sprache ${l.name}',
          ),
      Command(
        app.isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        app.isDark ? AppStrings.toLight : AppStrings.toDark,
        () => app.setDark(!app.isDark),
        'theme dark light داكن فاتح',
      ),
    ]);
  }

  List<String> get _names => [
    AppStrings.navWork,
    AppStrings.navEngine,
    AppStrings.navAbout,
    AppStrings.navSkills,
    AppStrings.navPath,
    AppStrings.navContact,
  ];

  @override
  Widget build(BuildContext context) {
    // Reading the theme here also rebuilds the page on a language change.
    final paper = context.ink.paper;
    final sections = [
      StageSection(onSeeWork: () => _go(0)),
      WorkSection(key: _keys[0]),
      EngineSection(key: _keys[1]),
      AboutSection(key: _keys[2]),
      SkillsSection(key: _keys[3]),
      PathSection(key: _keys[4]),
      const IdentitySection(),
      ContactSection(key: _keys[5]),
    ];
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): _menu,
        const SingleActivator(LogicalKeyboardKey.keyK, meta: true): _menu,
      },
      child: PrimaryScrollController(
        controller: _scroll,
        child: Focus(
          autofocus: true,
          child: Scaffold(
            backgroundColor: paper,
            body: ScrollScope(
              controller: _scroll,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    controller: _scroll,
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      children: [
                        for (final s in sections) RepaintBoundary(child: s),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: ValueListenableBuilder(
                      valueListenable: _active,
                      builder: (context, active, _) => Dock(
                        active: active,
                        onHome: () => _to(0),
                        onMenu: _menu,
                        onSummary: () => showSummary(context),
                        items: [
                          for (final (i, n) in _names.indexed)
                            (label: n, go: () => _go(i)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
