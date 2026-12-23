import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_scope.dart';
import '../../core/localization/app_strings.dart';
import '../../core/scroll/scroll_track.dart';
import '../../core/theme/ink_theme.dart';
import '../../core/utils/links.dart';
import '../../core/widgets/command_menu.dart';
import '../../core/widgets/dock.dart';
import '../../core/widgets/shot_wall.dart';
import '../../data/models/project.dart';
import '../../data/project_worlds.dart';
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

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final _scroll = SmoothScrollController();
  final _active = ValueNotifier(-1);
  late final _veil = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
    reverseDuration: const Duration(milliseconds: 420),
  );
  int _jump = 0;

  // In page order: work, engine, about, skills, path, contact.
  final _keys = List.generate(6, (_) => GlobalKey());

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_track);
    WidgetsBinding.instance.addPostFrameCallback((_) => _warmUp());
  }

  /// Decodes the project screens one at a time before they are reached, so
  /// nothing pops in or drops a frame on the way down.
  Future<void> _warmUp() async {
    for (final p in ProjectData.projects) {
      for (final shot in ProjectWorld.of(p).shots) {
        if (!mounted) return;
        await precacheImage(
          ShotWall.image(context, shot.asset),
          context,
          onError: (_, _) {},
        );
      }
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _veil.dispose();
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

  Future<void> _to(double offset) async {
    final target = offset.clamp(0.0, _scroll.position.maxScrollExtent);
    if (context.calm) {
      _scroll.jumpTo(target);
      return;
    }
    final jump = ++_jump;
    final d = target - _scroll.offset;
    // Near sections are scrolled to. Far ones are reached behind a short fade
    // instead of racing through every scene on the way.
    if (d.abs() <= context.vh * 1.5) {
      _veil.reverse();
      _scroll.animateTo(
        target,
        duration: const Duration(milliseconds: 850),
        curve: Curves.easeInOutCubic,
      );
      return;
    }
    await _veil.forward();
    if (!mounted || jump != _jump) return;
    _scroll.jumpTo(target - 70 * d.sign);
    _veil.reverse();
    _scroll.animateTo(
      target,
      duration: const Duration(milliseconds: 620),
      curve: Curves.easeOutCubic,
    );
  }

  void _go(int i) {
    // The headline of the projects is the last frame of the opening scene.
    if (i == 0) {
      _to(StageSection.floodedAt(context.vh));
      return;
    }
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
      WorkSection(key: _keys[0], onJump: _to),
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
                  IgnorePointer(
                    child: FadeTransition(
                      opacity: _veil,
                      child: ColoredBox(
                        color: paper,
                        child: const SizedBox.expand(),
                      ),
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
