import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/ink/ink_route.dart';
import '../../core/localization/app_strings.dart';
import '../../core/scroll/scroll_track.dart';
import '../../core/theme/ink_theme.dart';
import '../../core/utils/links.dart';
import '../../core/widgets/ink_button.dart';
import '../../core/widgets/lightbox.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/shot_wall.dart';
import '../../data/models/project.dart';
import '../../data/project_worlds.dart';

void openCaseStudy(
  BuildContext context,
  Project project,
  Offset origin, {
  bool replace = false,
}) {
  final route = InkRoute<void>(
    color: ProjectWorld.of(project).ground,
    origin: origin,
    builder: (_) => CaseStudyPage(project: project),
  );
  final nav = Navigator.of(context);
  replace ? nav.pushReplacement(route) : nav.push(route);
}

class CaseStudyPage extends StatefulWidget {
  final Project project;
  const CaseStudyPage({super.key, required this.project});

  @override
  State<CaseStudyPage> createState() => _CaseStudyPageState();
}

class _CaseStudyPageState extends State<CaseStudyPage> {
  final _scroll = SmoothScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final w = ProjectWorld.of(p);
    final all = ProjectData.projects;
    final next = all[(all.indexOf(p) + 1) % all.length];
    final compact = context.compact;
    final pad = EdgeInsets.symmetric(horizontal: context.gutter);
    final features = p.keyFeatures.value
        .split('\n')
        .map((l) => l.replaceFirst('•', '').trim())
        .where((l) => l.isNotEmpty)
        .toList();
    final notes = [
      if (p.architectureDesc != null)
        (AppStrings.architecture, p.architectureDesc!.value),
      if (p.aiIntegration != null) (AppStrings.aiPart, p.aiIntegration!.value),
      if (p.security != null) (AppStrings.security, p.security!.value),
      if (p.performance != null) (AppStrings.performance, p.performance!.value),
      (AppStrings.challenge, p.challenges.value),
      if (p.learnings != null) (AppStrings.learned, p.learnings!.value),
    ];

    final head = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          p.name.value,
          style: context.display(
            context.fluid(0.055, 37, 82),
            color: w.text,
            weight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            p.longDescription.value,
            style: context.body(
              size: compact ? 16.5 : 20,
              color: w.text,
              weight: FontWeight.w400,
            ),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (p.demoUrl != null)
              InkButton(
                label: AppStrings.live,
                color: w.accent,
                onColor: w.onAccent,
                onTap: (_) => Links.open(context, p.demoUrl!),
              ),
            if (p.githubUrl != null)
              InkButton(
                label: AppStrings.code,
                filled: p.demoUrl == null,
                color: p.demoUrl == null ? w.accent : w.text,
                onColor: p.demoUrl == null ? w.onAccent : w.ground,
                onTap: (_) => Links.open(context, p.githubUrl!),
              ),
          ],
        ),
      ],
    );

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
      },
      child: PrimaryScrollController(
        controller: _scroll,
        child: Focus(
          autofocus: true,
          child: Scaffold(
            backgroundColor: context.ink.paper,
            body: ScrollScope(
              controller: _scroll,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    controller: _scroll,
                    physics: const ClampingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          clipBehavior: Clip.hardEdge,
                          decoration: BoxDecoration(color: w.ground),
                          constraints: BoxConstraints(
                            minHeight: context.vh * (compact ? 0.7 : 0.94),
                          ),
                          padding: EdgeInsetsDirectional.fromSTEB(
                            context.gutter,
                            compact ? 96 : 60,
                            compact ? context.gutter : 0,
                            compact ? 40 : 60,
                          ),
                          child: compact
                              ? head
                              : Row(
                                  children: [
                                    Expanded(flex: 6, child: head),
                                    const SizedBox(width: 32),
                                    Expanded(
                                      flex: 5,
                                      child: SizedBox(
                                        height: context.vh * 0.94 - 120,
                                        child: ScrollTrack(
                                          builder: (_, t) => ShotWall(
                                            world: w,
                                            progress: t.through,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                        SizedBox(height: compact ? 64 : 130),
                        Padding(
                          padding: pad,
                          child: _Columns(
                            children: [
                              _Block(AppStrings.problem, p.problem.value),
                              _Block(AppStrings.solution, p.solution.value),
                            ],
                          ),
                        ),
                        SizedBox(height: compact ? 48 : 90),
                        Padding(
                          padding: pad,
                          child: _Columns(
                            children: [
                              _Block(
                                AppStrings.role,
                                p.role.value,
                                small: true,
                              ),
                              _Block(
                                AppStrings.builtWith,
                                p.technologies.replaceAll(
                                  ' · ',
                                  AppStrings.isRTL ? '، ' : ', ',
                                ),
                                small: true,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: compact ? 64 : 130),
                        Container(
                          color: w.ground,
                          padding: pad.copyWith(
                            top: compact ? 60 : 110,
                            bottom: compact ? 60 : 110,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.features,
                                style: context.body(
                                  size: 18,
                                  color: w.accent,
                                  weight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 20),
                              for (final f in features)
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: compact ? 8 : 10,
                                  ),
                                  child: Text(
                                    f,
                                    style: context.display(
                                      context.fluid(0.021, 18, 30),
                                      color: w.text,
                                      weight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: compact ? 64 : 130),
                        for (var i = 0; i < notes.length; i += 2)
                          Padding(
                            padding: pad.copyWith(bottom: compact ? 0 : 70),
                            child: _Columns(
                              children: [
                                for (final (k, v) in notes.skip(i).take(2))
                                  _Block(k, v, small: true),
                              ],
                            ),
                          ),
                        SizedBox(height: compact ? 40 : 60),
                        Padding(
                          padding: pad,
                          child: Text(
                            AppStrings.screens,
                            style: context.display(
                              context.fluid(0.031, 26, 46),
                            ),
                          ),
                        ),
                        if (w.demoData)
                          Padding(
                            padding: pad.copyWith(top: 10),
                            child: Text(
                              AppStrings.demoData,
                              style: context.body(size: 16),
                            ),
                          ),
                        SizedBox(height: compact ? 24 : 48),
                        Padding(
                          padding: pad,
                          child: _Gallery(world: w),
                        ),
                        SizedBox(height: compact ? 64 : 130),
                        _NextProject(project: next),
                      ],
                    ),
                  ),
                  PositionedDirectional(
                    top: 0,
                    end: 0,
                    child: SafeArea(
                      minimum: const EdgeInsets.all(18),
                      child: DecoratedBox(
                        decoration: const BoxDecoration(
                          color: InkColors.dock,
                          shape: BoxShape.circle,
                        ),
                        child: RoundIcon(
                          icon: Icons.close_rounded,
                          label: AppStrings.close,
                          onTap: () => Navigator.of(context).maybePop(),
                        ),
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

class _Columns extends StatelessWidget {
  final List<Widget> children;
  const _Columns({required this.children});

  @override
  Widget build(BuildContext context) {
    if (context.compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final c in children)
            Padding(padding: const EdgeInsets.only(bottom: 36), child: c),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final c in children) Expanded(child: c),
        if (children.length == 1) const Spacer(),
      ],
    );
  }
}

class _Block extends StatelessWidget {
  final String title;
  final String body;
  final bool small;
  const _Block(this.title, this.body, {this.small = false});

  @override
  Widget build(BuildContext context) {
    final compact = context.compact;
    return Padding(
      padding: EdgeInsetsDirectional.only(end: compact ? 0 : 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.body(
              size: 18,
              color: context.ink.ink,
              weight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            body,
            style: small
                ? context.body(
                    size: compact ? 16.5 : 19,
                    color: context.ink.text,
                  )
                : context
                      .display(
                        context.fluid(0.015, 17, 21),
                        weight: FontWeight.w400,
                      )
                      .copyWith(height: AppStrings.isRTL ? 1.75 : 1.45),
          ),
        ],
      ),
    );
  }
}

class _Gallery extends StatelessWidget {
  final ProjectWorld world;
  const _Gallery({required this.world});

  @override
  Widget build(BuildContext context) {
    final items = [
      for (final s in world.shots) (asset: s.asset, caption: s.caption.value),
    ];
    Widget tile(int i) => Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Pressable(
        label: items[i].caption,
        focusRadius: 14,
        onTap: () => showLightbox(context, items, start: i),
        builder: (context, active, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: AnimatedScale(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutCubic,
                scale: active ? 1.03 : 1,
                child: Image.asset(
                  items[i].asset,
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  filterQuality: FilterQuality.medium,
                  excludeFromSemantics: true,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              items[i].caption,
              style: context.body(size: 15, weight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
    final indices = List.generate(items.length, (i) => i);
    if (context.compact) return Column(children: indices.map(tile).toList());
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: indices.where((i) => i.isEven).map(tile).toList(),
          ),
        ),
        const SizedBox(width: 28),
        Expanded(
          child: Column(
            children: indices.where((i) => i.isOdd).map(tile).toList(),
          ),
        ),
      ],
    );
  }
}

class _NextProject extends StatelessWidget {
  final Project project;
  const _NextProject({required this.project});

  @override
  Widget build(BuildContext context) {
    final w = ProjectWorld.of(project);
    return Pressable(
      label: '${AppStrings.nextProject}: ${project.name.value}',
      focusRadius: 0,
      onTap: () {
        final box = context.findRenderObject()! as RenderBox;
        openCaseStudy(
          context,
          project,
          box.localToGlobal(box.size.center(Offset.zero)),
          replace: true,
        );
      },
      builder: (context, active, _) => Container(
        color: w.ground,
        padding: EdgeInsets.symmetric(
          horizontal: context.gutter,
          vertical: context.compact ? 70 : 120,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.nextProject,
              style: context.body(
                size: 18,
                color: w.accent,
                weight: FontWeight.w500,
              ),
            ),
            AnimatedSlide(
              duration: const Duration(milliseconds: 360),
              curve: Curves.easeOutCubic,
              offset: Offset(active ? (AppStrings.isRTL ? -0.02 : 0.02) : 0, 0),
              child: Text(
                project.name.value,
                style: context.display(
                  context.fluid(0.05, 34, 76),
                  color: w.text,
                  weight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
