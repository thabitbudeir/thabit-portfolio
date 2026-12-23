import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/ink_theme.dart';
import '../../../core/widgets/pressable.dart';
import '../../../data/models/project.dart';
import '../../../data/models/skill.dart';
import 'engine_section.dart' show Choice;
import 'section.dart';

/// Tools and projects point at each other: choose either side and the other
/// one answers.
class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  String? _project = 'aurix';
  String? _skill;
  String? _hover;

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    final focus = _hover ?? _skill;
    final focused = focus == null
        ? null
        : skills.firstWhere((s) => s.id == focus);
    bool projectOn(String id) =>
        focused != null ? focused.projects.contains(id) : _project == id;
    bool skillOn(Skill s) => focused != null
        ? s.id == focus
        : _project == null || s.projects.contains(_project);

    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(AppStrings.skillsTitle, body: AppStrings.skillsBody),
          SizedBox(height: context.compact ? 30 : 48),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in ProjectData.projects)
                Choice(
                  label: p.name.value,
                  selected: projectOn(p.id),
                  onTap: () => setState(() {
                    _project = _project == p.id && _skill == null ? null : p.id;
                    _skill = null;
                  }),
                ),
            ],
          ),
          SizedBox(height: context.compact ? 26 : 44),
          Wrap(
            spacing: context.fluid(0.028, 16, 42),
            runSpacing: context.compact ? 2 : 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final s in skills)
                Pressable(
                  label: s.name.value,
                  selected: skillOn(s),
                  focusRadius: 14,
                  onHover: (v) => setState(() => _hover = v ? s.id : null),
                  onTap: () =>
                      setState(() => _skill = _skill == s.id ? null : s.id),
                  builder: (context, active, _) => AnimatedDefaultTextStyle(
                    duration: Duration(milliseconds: context.calm ? 0 : 260),
                    style: context.display(
                      context.fluid(0.056, 32, 84),
                      color: skillOn(s)
                          ? c.ink
                          : c.text.withValues(alpha: 0.17),
                    ),
                    child: Text(s.name.value),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 52,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: focused != null && focused.projects.isEmpty ? 1 : 0,
              child: Text(
                AppStrings.skillElsewhere,
                style: context.body(size: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
