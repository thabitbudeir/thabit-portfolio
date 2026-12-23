import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/ink/ink_field.dart';
import '../../../core/ink/ink_flood.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/scroll/scroll_track.dart';
import '../../../core/theme/ink_theme.dart';
import '../../../core/utils/links.dart';
import '../../../core/widgets/fit_height.dart';
import '../../../core/widgets/ink_button.dart';

/// The opening scene. One body of ink writes the name, then becomes the
/// monogram, a phone and a network as the page scrolls, and finally floods the
/// screen to hand over to the projects.
class StageSection extends StatefulWidget {
  final VoidCallback onSeeWork;
  const StageSection({super.key, required this.onSeeWork});

  /// Scroll distance per chapter, in viewport heights.
  static const chapter = 1.0;
  static const chapters = 4;

  /// Offset at which the ink has covered everything.
  static double floodedAt(double vh) => vh * chapter * chapters;

  @override
  State<StageSection> createState() => _StageSectionState();
}

class _StageSectionState extends State<StageSection> {
  final _pointer = ValueNotifier<Offset?>(null);

  @override
  void dispose() {
    _pointer.dispose();
    super.dispose();
  }

  List<InkPose> _poses(Size s) {
    final side = AppStrings.isRTL ? 0.27 : 0.73;
    if (context.stacked) {
      final c = Offset(s.width / 2, s.height * 0.29);
      final most = math.min(s.width * 0.86, s.height * 0.44);
      return [
        InkPose(
          InkShape.name,
          Offset(s.width / 2, s.height * 0.27),
          math.min(s.width * 0.94, s.height * 0.9),
        ),
        InkPose(InkShape.monogram, c, most),
        InkPose(InkShape.phone, c, math.min(s.height * 0.46, s.width)),
        InkPose(InkShape.network, c, most * 1.04),
      ];
    }
    final c = Offset(s.width * side, s.height * 0.46);
    return [
      InkPose(
        InkShape.name,
        Offset(s.width * 0.5, s.height * 0.31),
        math.min(s.width * 0.8, s.height * 1.45),
      ),
      InkPose(InkShape.monogram, c, math.min(s.width * 0.42, s.height * 0.78)),
      InkPose(InkShape.phone, c, math.min(s.width * 0.55, s.height * 0.82)),
      InkPose(InkShape.network, c, math.min(s.width * 0.46, s.height * 0.92)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final vh = context.vh;
    return Pinned(
      extra: StageSection.floodedAt(vh) + vh * 0.25,
      builder: (context, scrolled) {
        final s = scrolled / (vh * StageSection.chapter);
        final flood = ((s - 3.25) / 0.7).clamp(0.0, 1.0);
        final size = Size(context.vw, vh);
        final poses = _poses(size);
        return MouseRegion(
          onHover: (e) => _pointer.value = e.localPosition,
          onExit: (_) => _pointer.value = null,
          child: Listener(
            onPointerDown: (e) => _pointer.value = e.localPosition,
            onPointerMove: (e) => _pointer.value = e.localPosition,
            onPointerUp: (e) {
              if (e.kind.name == 'touch') _pointer.value = null;
            },
            onPointerCancel: (_) => _pointer.value = null,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Semantics(
                  label: 'Thabit Budeir',
                  image: true,
                  child: InkField(
                    poses: poses,
                    phase: s.clamp(0.0, 3.0),
                    color: context.ink.ink,
                    active: flood < 1,
                    write: true,
                    pointer: _pointer,
                  ),
                ),
                _Fade(
                  at: 0,
                  s: s,
                  child: _Hero(onSeeWork: widget.onSeeWork),
                ),
                _Fade(
                  at: 1,
                  s: s,
                  child: _Chapter(
                    AppStrings.drawTitle,
                    AppStrings.drawBody,
                    const ['Figma', 'UI/UX', 'Prototypes', 'Design systems'],
                  ),
                ),
                _Fade(
                  at: 2,
                  s: s,
                  child: _Chapter(
                    AppStrings.buildTitle,
                    AppStrings.buildBody,
                    const ['Flutter', 'Dart', 'GetX', 'Laravel', 'Firebase'],
                  ),
                ),
                _Fade(
                  at: 3,
                  s: s,
                  child: _Chapter(
                    AppStrings.thinkTitle,
                    AppStrings.thinkBody,
                    const ['OCR', 'NLP', 'RAG', 'AHP', 'TOPSIS'],
                  ),
                ),
                InkFlood(
                  t: flood,
                  color: InkColors.flood,
                  origin: poses.last.center,
                ),
                if (s > 3.5)
                  Opacity(
                    opacity: ((s - 3.6) / 0.3).clamp(0.0, 1.0),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: context.gutter,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1180),
                          child: Text(
                            AppStrings.workTitle,
                            textAlign: TextAlign.center,
                            style: context.display(
                              context.fluid(0.075, 42, 116),
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Text that belongs to one stop of the scene.
class _Fade extends StatelessWidget {
  final double at;
  final double s;
  final Widget child;
  const _Fade({required this.at, required this.s, required this.child});

  @override
  Widget build(BuildContext context) {
    final d = s - at;
    final o = (1.75 - d.abs() * 3.7).clamp(0.0, 1.0);
    if (o == 0) return const SizedBox.shrink();
    return IgnorePointer(
      ignoring: o < 0.6,
      child: Opacity(
        opacity: o,
        child: Transform.translate(offset: Offset(0, -d * 90), child: child),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final VoidCallback onSeeWork;
  const _Hero({required this.onSeeWork});

  @override
  Widget build(BuildContext context) {
    final compact = context.stacked;
    final title = Semantics(
      header: true,
      child: Text(
        AppStrings.heroTitle,
        style: context.display(context.fluid(0.044, 32, 66)),
      ),
    );
    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppStrings.heroBody,
          style: context.body(size: compact ? 15.5 : 17),
        ),
        SizedBox(height: compact ? 18 : 26),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            InkButton(label: AppStrings.seeWork, onTap: (_) => onSeeWork()),
            InkButton(
              label: AppStrings.openCv,
              filled: false,
              onTap: (_) => Links.open(context, Links.cv),
            ),
          ],
        ),
      ],
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.gutter,
        // Leaves the upper part of the screen to the signature.
        context.vh * (compact ? 0.42 : 0.5),
        context.gutter,
        compact ? 96 : (context.vh < 560 ? 76 : 112),
      ),
      child: FitHeight(
        alignment: AlignmentDirectional.bottomStart,
        child: compact
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [title, const SizedBox(height: 14), side],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(flex: 6, child: title),
                  const SizedBox(width: 56),
                  Expanded(flex: 5, child: side),
                ],
              ),
      ),
    );
  }
}

class _Chapter extends StatelessWidget {
  final String title;
  final String body;
  final List<String> tools;
  const _Chapter(this.title, this.body, this.tools);

  @override
  Widget build(BuildContext context) {
    final compact = context.stacked;
    final text = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.display(context.fluid(0.062, 38, 98))),
        SizedBox(height: compact ? 14 : 26),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Text(body, style: context.body(size: compact ? 16 : 19)),
        ),
        SizedBox(height: compact ? 16 : 28),
        Wrap(
          spacing: 20,
          runSpacing: 6,
          children: [
            for (final t in tools)
              Text(
                t,
                style: context.body(
                  size: 15,
                  weight: FontWeight.w500,
                  color: context.ink.ink,
                ),
              ),
          ],
        ),
      ],
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(
        context.gutter,
        compact ? context.vh * 0.5 : 24,
        context.gutter,
        compact ? 100 : 84,
      ),
      child: FractionallySizedBox(
        widthFactor: compact ? 1 : 0.48,
        alignment: AlignmentDirectional.centerStart,
        child: FitHeight(
          alignment: compact
              ? AlignmentDirectional.bottomStart
              : AlignmentDirectional.centerStart,
          child: text,
        ),
      ),
    );
  }
}
