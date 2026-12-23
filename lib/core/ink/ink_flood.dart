import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Ink spreading from a point until it covers everything. Used for the end of
/// the opening scene and for every page change.
class InkFlood extends StatelessWidget {
  final double t;
  final Offset? origin;
  final Color color;
  const InkFlood({
    super.key,
    required this.t,
    required this.color,
    this.origin,
  });

  static ui.FragmentProgram? _program;

  static Future<void> warmUp() async {
    try {
      _program = await ui.FragmentProgram.fromAsset('shaders/ink_flood.frag');
    } catch (_) {
      // Without shader support the flood falls back to a plain circle.
    }
  }

  @override
  Widget build(BuildContext context) {
    if (t <= 0) return const SizedBox.shrink();
    if (t >= 1) return ColoredBox(color: color, child: const SizedBox.expand());
    return CustomPaint(
      size: Size.infinite,
      painter: _FloodPainter(t, origin, color, _program),
    );
  }
}

class _FloodPainter extends CustomPainter {
  final double t;
  final Offset? origin;
  final Color color;
  final ui.FragmentProgram? program;
  _FloodPainter(this.t, this.origin, this.color, this.program);

  @override
  void paint(Canvas canvas, Size size) {
    final o = origin ?? size.center(Offset.zero);
    final paint = Paint();
    if (program == null) {
      canvas.drawCircle(o, t * 1.5 * size.longestSide, paint..color = color);
      return;
    }
    final shader = program!.fragmentShader()
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, o.dx)
      ..setFloat(3, o.dy)
      ..setFloat(4, t)
      ..setFloat(5, color.r)
      ..setFloat(6, color.g)
      ..setFloat(7, color.b);
    canvas.drawRect(Offset.zero & size, paint..shader = shader);
  }

  @override
  bool shouldRepaint(_FloodPainter old) =>
      old.t != t || old.color != color || old.origin != origin;
}
