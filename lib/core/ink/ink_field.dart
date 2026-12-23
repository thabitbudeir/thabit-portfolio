import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

/// Order of the point clouds inside `assets/ink/shapes.bin`.
enum InkShape { name, monogram, phone, network, signature }

/// Point clouds sampled from the brand artwork. Every shape has the same
/// number of points, so one drop of ink can travel from any shape to the next.
class InkShapes {
  final int count;
  final List<Float32List> points;
  const InkShapes(this.count, this.points);

  static InkShapes? _cached;
  static InkShapes? get cached => _cached;

  static Future<InkShapes> load() async {
    if (_cached != null) return _cached!;
    final data = await rootBundle.load('assets/ink/shapes.bin');
    final n = data.getUint32(0, Endian.little);
    var at = 4;
    final shapes = <Float32List>[];
    for (var s = 0; s < InkShape.values.length; s++) {
      at += 8; // width and height of the shape, unused here
      final pts = Float32List(n * 2);
      for (var i = 0; i < n * 2; i++) {
        pts[i] = data.getInt16(at, Endian.little) / 32000;
        at += 2;
      }
      shapes.add(pts);
    }
    return _cached = InkShapes(n, shapes);
  }
}

/// A shape placed on the canvas: its centre and the length of its longest side.
@immutable
class InkPose {
  final InkShape shape;
  final Offset center;
  final double extent;
  const InkPose(this.shape, this.center, this.extent);
}

/// Thousands of ink drops that hold the shape described by [poses] at
/// [phase], and part around the pointer.
class InkField extends StatefulWidget {
  final List<InkPose> poses;

  /// 0 is the first pose, 1 the second, and so on; fractions are in between.
  final double phase;
  final Color color;
  final bool active;

  /// Writes the first pose from left to right the first time it is shown.
  final bool write;
  final ValueNotifier<Offset?>? pointer;

  const InkField({
    super.key,
    required this.poses,
    required this.phase,
    required this.color,
    this.active = true,
    this.write = false,
    this.pointer,
  });

  @override
  State<InkField> createState() => _InkFieldState();
}

class _InkFieldState extends State<InkField>
    with SingleTickerProviderStateMixin {
  static const _writeSeconds = 2.1;

  late final Ticker _ticker = createTicker(_tick);
  final _repaint = ValueNotifier(0);
  final _rnd = math.Random(4);

  InkShapes? _shapes;
  int _n = 0;
  int _stride = 1;
  late Float32List _x, _y, _vx, _vy, _delay, _curl;
  late List<int> _bucket;
  double _written = 0;
  int _visible = 0;
  Duration _last = Duration.zero;
  double _time = 0;
  bool _calm = false;

  @override
  void initState() {
    super.initState();
    final ready = InkShapes.cached;
    if (ready != null) {
      _shapes = ready;
    } else {
      InkShapes.load().then((s) {
        if (!mounted) return;
        setState(() => _shapes = s);
        _setUp();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _calm = MediaQuery.disableAnimationsOf(context);
    if (_shapes != null && _n == 0) _setUp();
  }

  void _setUp() {
    final total = _shapes!.count;
    _stride = MediaQuery.sizeOf(context).width < 700 ? 2 : 1;
    _n = total ~/ _stride;
    _x = Float32List(_n);
    _y = Float32List(_n);
    _vx = Float32List(_n);
    _vy = Float32List(_n);
    _delay = Float32List(_n);
    _curl = Float32List(_n);
    _bucket = List.filled(_n, 0);
    for (var i = 0; i < _n; i++) {
      _delay[i] = _rnd.nextDouble();
      _curl[i] = (_rnd.nextDouble() - 0.5) * 2;
      final r = _rnd.nextDouble();
      _bucket[i] = r < 0.45 ? 0 : (r < 0.8 ? 1 : (r < 0.96 ? 2 : 3));
    }
    final write = widget.write && !_calm && widget.phase < 0.05;
    _written = write ? 0 : 1;
    _visible = write ? 0 : _n;
    if (!write) _snap();
    _sync();
  }

  void _snap() {
    _prepare();
    for (var i = 0; i < _n; i++) {
      _aim(i);
      _x[i] = _tx;
      _y[i] = _ty;
      _vx[i] = 0;
      _vy[i] = 0;
    }
    _repaint.value++;
  }

  void _sync() {
    if (_n == 0) return;
    if (_calm) {
      if (_ticker.isActive) _ticker.stop();
      _written = 1;
      _visible = _n;
      _snap();
      return;
    }
    if (widget.active && !_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    } else if (!widget.active && _ticker.isActive) {
      _ticker.stop();
    }
  }

  @override
  void didUpdateWidget(InkField old) {
    super.didUpdateWidget(old);
    _sync();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _repaint.dispose();
    super.dispose();
  }

  static double _smooth(double v) {
    final t = v < 0 ? 0.0 : (v > 1 ? 1.0 : v);
    return t * t * (3 - 2 * t);
  }

  // Everything about the current phase that is the same for every drop.
  late Float32List _from, _to;
  late InkPose _a, _b;
  double _local = 0;
  // Result of [_aim], kept in fields so the inner loop allocates nothing.
  double _tx = 0, _ty = 0;

  void _prepare() {
    final poses = widget.poses;
    final last = poses.length - 1;
    final p = widget.phase.clamp(0.0, last.toDouble());
    final a = math.min(p.floor(), math.max(0, last - 1));
    _a = poses[a];
    _b = poses[math.min(a + 1, last)];
    _from = _shapes!.points[_a.shape.index];
    _to = _shapes!.points[_b.shape.index];
    _local = p - a;
  }

  /// Where drop [i] wants to be.
  void _aim(int i) {
    final j = i * _stride * 2;
    _tx = _a.center.dx + _from[j] * _a.extent;
    _ty = _a.center.dy + _from[j + 1] * _a.extent;
    // Each drop leaves at its own moment, and rests around whole numbers.
    final k = _smooth((_local - 0.2 - _delay[i] * 0.3) / 0.3);
    if (k <= 0) return;
    final bx = _b.center.dx + _to[j] * _b.extent;
    final by = _b.center.dy + _to[j + 1] * _b.extent;
    final arc = k >= 1
        ? 0.0
        : math.sin(math.pi * k) * _curl[i] * _a.extent * 0.22;
    _tx += (bx - _tx) * k + arc * 0.6;
    _ty += (by - _ty) * k + arc;
  }

  void _tick(Duration elapsed) {
    if (_shapes == null) return;
    var dt = _last == Duration.zero
        ? 1 / 60
        : (elapsed - _last).inMicroseconds / 1e6;
    _last = elapsed;
    dt = dt.clamp(0.001, 0.05);
    _time += dt;
    _prepare();

    if (_written < 1) {
      _written = widget.phase > 0.12
          ? 1
          : math.min(1, _written + dt / _writeSeconds);
      final upTo = (_n * Curves.easeInOutSine.transform(_written)).round();
      if (_visible < upTo) {
        _aim(math.min(upTo, _n - 1));
        for (var i = _visible; i < upTo; i++) {
          _x[i] = _tx;
          _y[i] = _ty;
          _vx[i] = (_rnd.nextDouble() - 0.3) * 620;
          _vy[i] = (_rnd.nextDouble() - 0.6) * 620;
        }
        _visible = upTo;
      }
    }

    final pointer = widget.pointer?.value;
    final reach = widget.poses.first.extent * 0.11 + 40;
    final reach2 = reach * reach;
    const stiffness = 95.0;
    final damping = math.exp(-11.5 * dt);
    for (var i = 0; i < _visible; i++) {
      _aim(i);
      final wobble = _delay[i] * 6.28;
      final tx = _tx + math.sin(_time * 1.1 + wobble) * 0.7;
      final ty = _ty + math.cos(_time * 0.9 + wobble * 2) * 0.7;
      var fx = (tx - _x[i]) * stiffness;
      var fy = (ty - _y[i]) * stiffness;
      if (pointer != null) {
        final dx = _x[i] - pointer.dx, dy = _y[i] - pointer.dy;
        final d2 = dx * dx + dy * dy;
        if (d2 < reach2) {
          final d = math.sqrt(d2) + 0.01;
          final f = (1 - d / reach) * (5200 + 5200 * _delay[i]);
          fx += dx / d * f - dy / d * f * 0.35;
          fy += dy / d * f + dx / d * f * 0.35;
        }
      }
      _vx[i] = (_vx[i] + fx * dt) * damping;
      _vy[i] = (_vy[i] + fy * dt) * damping;
      _x[i] += _vx[i] * dt;
      _y[i] += _vy[i] * dt;
    }
    _repaint.value++;
  }

  double get _dot {
    final poses = widget.poses;
    final p = widget.phase.clamp(0.0, poses.length - 1.0);
    final a = p.floor(), b = p.ceil();
    final extent = ui.lerpDouble(poses[a].extent, poses[b].extent, p - a)!;
    return (extent * 0.0032 * (_stride == 2 ? 1.35 : 1)).clamp(1.5, 4.6);
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.infinite,
        painter: _shapes == null || _n == 0 ? null : _InkPainter(this),
      ),
    );
  }
}

class _InkPainter extends CustomPainter {
  final _InkFieldState s;
  final Color color;
  _InkPainter(this.s) : color = s.widget.color, super(repaint: s._repaint);

  static const _sizes = [0.8, 1.05, 1.35, 1.9];
  static const _alphas = [0.95, 1.0, 0.85, 0.7];

  @override
  void paint(Canvas canvas, Size size) {
    final n = s._visible;
    if (n == 0) return;
    final buffers = List.generate(4, (_) => Float32List(n * 2));
    final fill = [0, 0, 0, 0];
    for (var i = 0; i < n; i++) {
      final b = s._bucket[i];
      final k = fill[b];
      buffers[b][k] = s._x[i];
      buffers[b][k + 1] = s._y[i];
      fill[b] = k + 2;
    }
    final dot = s._dot;
    final paint = Paint()..strokeCap = StrokeCap.round;
    for (var b = 0; b < 4; b++) {
      if (fill[b] == 0) continue;
      paint
        ..strokeWidth = dot * _sizes[b]
        ..color = color.withValues(alpha: _alphas[b]);
      canvas.drawRawPoints(
        ui.PointMode.points,
        Float32List.sublistView(buffers[b], 0, fill[b]),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_InkPainter old) => true;
}
