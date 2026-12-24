import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/scroll/scroll_track.dart';
import '../../../core/theme/ink_theme.dart';
import '../../../core/widgets/lightbox.dart';
import '../../../core/widgets/pressable.dart';
import '../../../data/models/certificate.dart';
import '../../../data/models/experience.dart';
import 'section.dart';

/// The steps so far along one pen stroke, then the certificates as sheets on a desk.
class PathSection extends StatelessWidget {
  const PathSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(AppStrings.pathTitle),
          SizedBox(height: context.compact ? 32 : 52),
          ScrollTrack(
            builder: (context, track) {
              final t = context.calm
                  ? 1.0
                  : ((track.viewport * 0.72 - track.top) / track.height).clamp(
                      0.0,
                      1.0,
                    );
              return CustomPaint(
                painter: _StrokePainter(
                  t: t,
                  ink: context.ink.ink,
                  faint: context.ink.line,
                  rtl: AppStrings.isRTL,
                  x: context.compact ? 9 : 129,
                ),
                child: Column(
                  children: [
                    for (final (i, step) in pathSteps.indexed)
                      _Step(step, reached: t >= i / pathSteps.length + 0.02),
                  ],
                ),
              );
            },
          ),
          SizedBox(height: context.compact ? 48 : 80),
          Text(
            AppStrings.certTitle,
            style: context.display(context.fluid(0.023, 22, 32)),
          ),
          const SizedBox(height: 8),
          Text(AppStrings.certHint, style: context.body(size: 16)),
          SizedBox(height: context.compact ? 26 : 44),
          const _Desk(),
        ],
      ),
    );
  }
}

class _StrokePainter extends CustomPainter {
  final double t, x;
  final Color ink, faint;
  final bool rtl;
  _StrokePainter({
    required this.t,
    required this.ink,
    required this.faint,
    required this.rtl,
    required this.x,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = rtl ? size.width - x : x;
    final end = size.height - 30;
    final path = Path()..moveTo(cx, 12);
    // A hand never draws a perfectly straight line.
    for (var y = 12.0; y <= end; y += 6) {
      path.lineTo(cx + math.sin(y / 61) * 2.2 + math.sin(y / 23) * 0.9, y);
    }
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(
      path,
      p
        ..color = faint
        ..strokeWidth = 2,
    );
    final m = path.computeMetrics().first;
    if (t > 0) {
      canvas.drawPath(
        m.extractPath(0, m.length * t),
        p
          ..color = ink
          ..strokeWidth = 5,
      );
    }
  }

  @override
  bool shouldRepaint(_StrokePainter old) =>
      old.t != t || old.ink != ink || old.rtl != rtl || old.x != x;
}

class _Step extends StatelessWidget {
  final PathStep step;
  final bool reached;
  const _Step(this.step, {required this.reached});

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    final compact = context.compact;
    final year = AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 300),
      style: context.display(
        compact ? 19 : 23,
        color: reached ? c.ink : c.soft,
      ),
      child: Text(step.year ?? AppStrings.now),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: compact ? 32 : 44),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!compact) SizedBox(width: 116, child: year),
          AnimatedContainer(
            duration: const Duration(milliseconds: 380),
            curve: Curves.easeOutBack,
            margin: EdgeInsets.only(top: compact ? 4 : 5),
            width: 18,
            height: 18,
            transformAlignment: Alignment.center,
            transform: Matrix4.diagonal3Values(
              reached ? 1.25 : 0.7,
              reached ? 1.25 : 0.7,
              1,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: reached ? c.ink : c.paper,
              border: Border.all(color: reached ? c.ink : c.soft, width: 2),
            ),
          ),
          SizedBox(width: compact ? 22 : 48),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (compact) year,
                Text(
                  step.title.value,
                  style: context.display(
                    compact ? 18 : 21,
                    weight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  step.year != null && (step.ongoing || step.until != null)
                      ? '${step.place.value} (${step.year} – ${step.until?.value ?? AppStrings.untilNow})'
                      : step.place.value,
                  style: context.body(
                    size: 16,
                    color: c.text,
                    weight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Text(step.body.value, style: context.body(size: 16)),
                ),
              ],
            ),
          ),
          if (step.logo != null)
            Padding(
              padding: EdgeInsetsDirectional.only(start: compact ? 14 : 32),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  step.logo!,
                  height: compact ? 42 : 64,
                  filterQuality: FilterQuality.medium,
                  excludeFromSemantics: true,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Desk extends StatefulWidget {
  const _Desk();

  @override
  State<_Desk> createState() => _DeskState();
}

class _DeskState extends State<_Desk> {
  int? _up;

  void _open(int i) => showLightbox(context, [
    for (final c in certificates)
      (
        asset: c.imageUrl,
        caption: '${c.title.value} (${c.organization.value})',
      ),
  ], start: i);

  @override
  Widget build(BuildContext context) {
    if (context.compact) {
      return SizedBox(
        height: 310,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          itemCount: certificates.length,
          separatorBuilder: (_, _) => const SizedBox(width: 16),
          itemBuilder: (_, i) => SizedBox(
            width: 264,
            child: Align(
              alignment: Alignment.topCenter,
              child: _Sheet(certificates[i], onTap: () => _open(i)),
            ),
          ),
        ),
      );
    }
    const tilt = [-0.05, 0.035, -0.02, 0.045, -0.04];
    const drop = [18.0, 0.0, 34.0, 8.0, 26.0];
    return LayoutBuilder(
      builder: (context, box) {
        final n = certificates.length;
        final w = math.min(330.0, box.maxWidth * 0.27);
        final step = (box.maxWidth - w) / (n - 1);
        // The newest certificate lies on top.
        final order = [
          for (var i = n - 1; i >= 0; i--)
            if (i != _up) i,
          ?_up,
        ];
        return SizedBox(
          height: w * 1.12 + 60,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (final i in order)
                PositionedDirectional(
                  key: ValueKey(i),
                  start: step * i,
                  top: drop[i % drop.length],
                  width: w,
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: context.calm ? 0 : 320),
                    curve: Curves.easeOutBack,
                    transformAlignment: Alignment.center,
                    transform: _up == i
                        ? (Matrix4.identity()
                            ..translateByDouble(0, -18, 0, 1)
                            ..scaleByDouble(1.06, 1.06, 1, 1))
                        : Matrix4.rotationZ(tilt[i % tilt.length]),
                    child: _Sheet(
                      certificates[i],
                      onTap: () => _open(i),
                      onHover: (v) => setState(() {
                        if (v) {
                          _up = i;
                        } else if (_up == i) {
                          _up = null;
                        }
                      }),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Sheet extends StatelessWidget {
  final Certificate certificate;
  final VoidCallback onTap;
  final void Function(bool)? onHover;
  const _Sheet(this.certificate, {required this.onTap, this.onHover});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF16133A);
    return Pressable(
      label: '${certificate.title.value}, ${certificate.organization.value}',
      focusRadius: 6,
      onTap: onTap,
      onHover: onHover,
      builder: (context, active, _) => DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0x1F16133A)),
          boxShadow: [
            BoxShadow(
              color: InkColors.flood.withValues(alpha: active ? 0.30 : 0.14),
              blurRadius: active ? 40 : 18,
              offset: Offset(0, active ? 22 : 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1.34,
                child: Image.asset(
                  certificate.imageUrl,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  filterQuality: FilterQuality.medium,
                  excludeFromSemantics: true,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 14, 4, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      certificate.title.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.body(
                        size: 16,
                        color: ink,
                        weight: FontWeight.w500,
                        height: 1.4,
                      ),
                    ),
                    Text(
                      certificate.organization.value,
                      style: context.body(
                        size: 14,
                        color: ink,
                        weight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                    Text(
                      certificate.detail.value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.body(
                        size: 13,
                        color: const Color(0xFF55537A),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
