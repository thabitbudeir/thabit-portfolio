import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../data/project_worlds.dart';
import '../localization/app_strings.dart';
import '../theme/ink_theme.dart';

/// Screens of a project on a tilted wall whose columns slide against each other
/// as [progress] goes from 0 to 1. Leans a little toward the pointer.
class ShotWall extends StatefulWidget {
  final ProjectWorld world;
  final double progress;
  const ShotWall({super.key, required this.world, required this.progress});

  /// Decoded near the size it is shown at, so every project fits in the cache.
  static ImageProvider image(BuildContext context, String asset) =>
      ResizeImage(AssetImage(asset), width: context.compact ? 640 : 900);

  @override
  State<ShotWall> createState() => _ShotWallState();
}

class _ShotWallState extends State<ShotWall> {
  Offset _lean = Offset.zero;

  @override
  Widget build(BuildContext context) {
    final shots = widget.world.shots;
    final side = AppStrings.isRTL ? -1.0 : 1.0;
    final calm = context.calm;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth, h = box.maxHeight;
        final columnWidth = widget.world.tall
            ? math.max(w * 0.42, 220.0)
            : math.max(w * 0.74, 300.0);
        const gap = 18.0;
        Widget column(int start, double shift) => Transform.translate(
          offset: Offset(0, shift),
          child: SizedBox(
            width: columnWidth,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < 4; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: gap),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image(
                        image: ShotWall.image(
                          context,
                          shots[(start + i * 2) % shots.length].asset,
                        ),
                        width: columnWidth,
                        fit: BoxFit.fitWidth,
                        filterQuality: FilterQuality.medium,
                        excludeFromSemantics: true,
                        gaplessPlayback: true,
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
        final travel = h * 0.42;
        final p = widget.progress;
        return MouseRegion(
          opaque: false,
          onHover: calm
              ? null
              : (e) => setState(
                  () => _lean = Offset(
                    e.localPosition.dx / w - 0.5,
                    e.localPosition.dy / h - 0.5,
                  ),
                ),
          onExit: (_) => setState(() => _lean = Offset.zero),
          child: TweenAnimationBuilder<Offset>(
            tween: Tween(end: _lean),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
            builder: (context, lean, child) => Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..translateByDouble(w * 0.12 * side, 0, 0, 1)
                ..setEntry(3, 2, 0.0009)
                ..rotateX(0.16 - lean.dy * 0.10)
                ..rotateY((-0.26 * side) + lean.dx * 0.14)
                ..rotateZ(0.09 * side),
              child: child,
            ),
            child: OverflowBox(
              alignment: AlignmentDirectional.centerStart.resolve(
                Directionality.of(context),
              ),
              minWidth: 0,
              minHeight: 0,
              maxWidth: double.infinity,
              maxHeight: double.infinity,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  column(0, travel * (0.55 - p)),
                  const SizedBox(width: gap),
                  column(1, -travel * (0.55 - p)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
