import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/scroll/scroll_track.dart';
import '../../../core/theme/ink_theme.dart';
import '../../../core/utils/links.dart';
import '../../../core/widgets/ink_button.dart';
import '../../../core/widgets/pressable.dart';
import '../../../core/widgets/shot_wall.dart';
import '../../../data/models/project.dart';
import '../../../data/project_worlds.dart';
import '../../case_study/case_study_page.dart';

/// Every project fills the screen in its own colours. The next one slides over
/// the last like a sheet on a pile.
class WorkSection extends StatelessWidget {
  /// Scrolls the page to an offset.
  final ValueChanged<double> onJump;
  const WorkSection({super.key, required this.onJump});

  static const _hold = 1.25;

  @override
  Widget build(BuildContext section) {
    final context = section;
    final projects = ProjectData.projects;
    final vh = context.vh;
    final per = vh * _hold;
    return Pinned(
      extra: per * (projects.length - 1) + vh * 0.35,
      builder: (context, scrolled) {
        final p = scrolled / per;
        final i = p.floor().clamp(0, projects.length - 1);
        // Rest first, then slide during the last viewport of scrolling.
        final slide = ((p - i - (1 - 1 / _hold)) * _hold).clamp(0.0, 1.0);
        final hasNext = i + 1 < projects.length;
        return ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: ProjectWorld.of(projects[i]).ground),
              Transform.scale(
                scale: 1 - 0.07 * slide,
                child: _Panel(
                  key: ValueKey(projects[i].id),
                  project: projects[i],
                  progress: (p - i + 1) / 2,
                ),
              ),
              if (slide > 0)
                IgnorePointer(
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: 0.45 * slide),
                  ),
                ),
              if (hasNext)
                Transform.translate(
                  offset: Offset(0, vh * (1 - slide)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(44 * (1 - slide)),
                    ),
                    child: _Panel(
                      key: ValueKey(projects[i + 1].id),
                      project: projects[i + 1],
                      progress: slide / 2 * 0.6 + 0.2 * slide,
                    ),
                  ),
                ),
              Align(
                alignment: Alignment.topCenter,
                child: _ProjectIndex(
                  current: slide > 0.5 && hasNext ? i + 1 : i,
                  onPick: (n) {
                    final top = contentTopOf(section);
                    if (top != null) onJump(top + n * per);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Which project is on screen, and a way straight to any other.
class _ProjectIndex extends StatelessWidget {
  final int current;
  final ValueChanged<int> onPick;
  const _ProjectIndex({required this.current, required this.onPick});

  @override
  Widget build(BuildContext context) {
    final named = context.vw >= 1180;
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(10, 12, 10, 0),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: InkColors.dock.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (n, p) in ProjectData.projects.indexed)
                  Pressable(
                    label: p.name.value,
                    selected: n == current,
                    focusColor: Colors.white,
                    onTap: () => onPick(n),
                    builder: (context, active, _) => named
                        ? _name(context, p, n == current, active)
                        : _tick(n == current, active),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _name(BuildContext context, Project p, bool on, bool active) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
        child: Text(
          p.name.value,
          style: context
              .body(
                size: 14,
                height: 1.4,
                weight: FontWeight.w400,
                color: Colors.white.withValues(alpha: on || active ? 1 : 0.66),
              )
              .copyWith(
                decoration: on ? TextDecoration.underline : null,
                decorationColor: Colors.white,
                decorationThickness: 1.4,
              ),
        ),
      );

  Widget _tick(bool on, bool active) => SizedBox(
    width: 34,
    height: 34,
    child: Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: on ? 22 : 9,
        height: 5,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: on || active ? 1 : 0.5),
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    ),
  );
}

class _Panel extends StatelessWidget {
  final Project project;
  final double progress;
  const _Panel({super.key, required this.project, required this.progress});

  @override
  Widget build(BuildContext context) {
    final w = ProjectWorld.of(project);
    final compact = context.stacked;
    final wall = ShotWall(world: w, progress: progress);
    final text = _PanelText(project: project, world: w);
    return ColoredBox(
      color: w.ground,
      child: compact
          ? Column(
              children: [
                Expanded(flex: 43, child: ClipRect(child: wall)),
                Expanded(
                  flex: 57,
                  child: Container(
                    color: w.ground,
                    alignment: AlignmentDirectional.topStart,
                    padding: EdgeInsets.fromLTRB(
                      context.gutter,
                      22,
                      context.gutter,
                      84,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.topStart,
                      child: SizedBox(
                        width: context.vw - context.gutter * 2,
                        child: text,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  flex: 46,
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      context.gutter,
                      68,
                      24,
                      96,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: SizedBox(
                          width: math.max(
                            300,
                            context.vw * 0.46 - context.gutter - 24,
                          ),
                          child: text,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(flex: 54, child: wall),
              ],
            ),
    );
  }
}

class _PanelText extends StatelessWidget {
  final Project project;
  final ProjectWorld world;
  const _PanelText({required this.project, required this.world});

  @override
  Widget build(BuildContext context) {
    final w = world;
    final compact = context.compact;
    final dim = w.text.withValues(alpha: 0.86);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          header: true,
          child: Text(
            project.name.value,
            style: context.display(
              context.fluid(0.05, 35, 76),
              color: w.text,
              weight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: compact ? 4 : 12),
        Text(
          project.description.value,
          style: context.body(
            size: compact ? 16 : 19,
            color: w.text,
            weight: FontWeight.w400,
            height: 1.45,
          ),
        ),
        SizedBox(height: compact ? 16 : 34),
        Wrap(
          spacing: compact ? 26 : 40,
          runSpacing: 14,
          children: [
            for (final f in w.facts)
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: compact ? 130 : 190),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      f.value,
                      textDirection: TextDirection.ltr,
                      style: context.display(
                        compact ? 23 : 31,
                        color: w.accent,
                      ),
                    ),
                    Text(
                      f.label.value,
                      style: context.body(
                        size: compact ? 13 : 14.5,
                        color: dim,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        SizedBox(height: compact ? 18 : 40),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            InkButton(
              label: AppStrings.readCase,
              color: w.accent,
              onColor: w.onAccent,
              onTap: (at) => openCaseStudy(context, project, at),
            ),
            if (project.githubUrl != null)
              InkButton(
                label: AppStrings.code,
                filled: false,
                color: w.text,
                onColor: w.ground,
                onTap: (_) => Links.open(context, project.githubUrl!),
              ),
          ],
        ),
      ],
    );
  }
}
