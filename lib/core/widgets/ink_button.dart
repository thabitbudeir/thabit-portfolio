import 'package:flutter/material.dart';

import '../theme/ink_theme.dart';
import 'pressable.dart';

/// A drop of ink spreads through the button from where the pointer came in.
class InkButton extends StatelessWidget {
  final String label;
  final void Function(Offset center) onTap;
  final IconData? icon;
  final bool filled;

  /// Fill, or outline and text when not [filled].
  final Color? color;

  /// Text on top of [color].
  final Color? onColor;

  const InkButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.filled = true,
    this.color,
    this.onColor,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? context.ink.ink;
    final on = onColor ?? context.ink.onInk;
    return Pressable(
      label: label,
      focusColor: c,
      onTap: () {
        final box = context.findRenderObject()! as RenderBox;
        onTap(box.localToGlobal(box.size.center(Offset.zero)));
      },
      builder: (context, active, at) {
        return TweenAnimationBuilder<double>(
          tween: Tween(end: active ? 1 : 0),
          duration: Duration(milliseconds: context.calm ? 0 : 420),
          curve: Curves.easeOutCubic,
          builder: (context, t, _) {
            final fg = filled ? on : Color.lerp(c, on, t)!;
            return CustomPaint(
              painter: _BlotPainter(
                base: filled ? c : Colors.transparent,
                blot: filled ? Color.lerp(c, on, 0.2)! : c,
                border: c,
                at: at,
                t: t,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, size: 18, color: fg),
                      const SizedBox(width: 10),
                    ],
                    Flexible(
                      child: Text(
                        label,
                        style: context.body(
                          size: 15,
                          weight: FontWeight.w500,
                          color: fg,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _BlotPainter extends CustomPainter {
  final Color base, blot, border;
  final Offset? at;
  final double t;
  _BlotPainter({
    required this.base,
    required this.blot,
    required this.border,
    required this.at,
    required this.t,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final shape = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(size.height / 2),
    );
    canvas.save();
    canvas.clipRRect(shape);
    canvas.drawRect(Offset.zero & size, Paint()..color = base);
    if (t > 0) {
      canvas.drawCircle(
        at ?? size.center(Offset.zero),
        t * size.width * 1.1,
        Paint()..color = blot,
      );
    }
    canvas.restore();
    canvas.drawRRect(
      shape.deflate(0.75),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = border,
    );
  }

  @override
  bool shouldRepaint(_BlotPainter old) =>
      old.t != t || old.base != base || old.border != border || old.at != at;
}
