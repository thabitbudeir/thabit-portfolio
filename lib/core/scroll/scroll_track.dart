import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

/// Mouse wheels jump ~100px per notch, which would make scroll-driven scenes
/// stutter. Every notch moves a target, and the page glides toward it, so
/// repeated notches blend into one movement.
class SmoothScrollController extends ScrollController {
  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) {
    return _SmoothScrollPosition(
      physics: physics,
      context: context,
      oldPosition: oldPosition,
    );
  }
}

class _SmoothScrollPosition extends ScrollPositionWithSingleContext {
  _SmoothScrollPosition({
    required super.physics,
    required super.context,
    super.oldPosition,
  });

  @override
  void pointerScroll(double delta) {
    final current = activity;
    final gliding = current is _Glide;
    final calm = MediaQuery.disableAnimationsOf(context.storageContext);
    // Trackpads already send small, smooth steps.
    if (calm || (!gliding && delta.abs() < 40)) {
      super.pointerScroll(delta);
      return;
    }
    final target = ((gliding ? current.target : pixels) + delta).clamp(
      minScrollExtent,
      maxScrollExtent,
    );
    if (gliding) {
      current.target = target;
    } else if (target != pixels) {
      beginActivity(_Glide(this, target, context.vsync));
    }
  }
}

/// Closes a fixed share of the remaining distance per unit of time, whatever
/// the frame rate.
class _Glide extends ScrollActivity {
  final ScrollPositionWithSingleContext _position;
  double target;
  late final Ticker _ticker;
  Duration _last = Duration.zero;

  _Glide(this._position, this.target, TickerProvider vsync) : super(_position) {
    _ticker = vsync.createTicker(_tick)..start();
  }

  void _tick(Duration elapsed) {
    final dt = math.min((elapsed - _last).inMicroseconds / 1e6, 0.05);
    _last = elapsed;
    final left = target - _position.pixels;
    if (left.abs() < 0.5) {
      _position.setPixels(target);
      _position.goIdle();
      return;
    }
    _position.setPixels(_position.pixels + left * (1 - math.exp(-dt * 9)));
  }

  @override
  bool get shouldIgnorePointer => false;

  @override
  bool get isScrolling => true;

  @override
  double get velocity => 0;

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }
}

/// Gives sections access to the page's scroll position.
class ScrollScope extends InheritedWidget {
  final ScrollController controller;
  const ScrollScope({
    super.key,
    required this.controller,
    required super.child,
  });

  static ScrollController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ScrollScope>()!.controller;

  @override
  bool updateShouldNotify(ScrollScope old) => old.controller != controller;
}

/// Position of [context]'s box in scroll coordinates, whatever the current
/// offset. Null until the box has been laid out.
double? contentTopOf(BuildContext context) {
  final box = context.findRenderObject();
  if (box is! RenderBox || !box.attached || !box.hasSize) return null;
  return RenderAbstractViewport.maybeOf(box)?.getOffsetToReveal(box, 0).offset;
}

/// Where a section sits in the viewport right now.
@immutable
class Track {
  /// Distance from the top of the viewport to the top of the section.
  final double top;
  final double height;
  final double viewport;
  const Track(this.top, this.height, this.viewport);

  /// 0 when the top edge enters at the bottom, 1 when it reaches [at] of the
  /// viewport height.
  double entered({double at = 0.35}) =>
      ((viewport - top) / (viewport * (1 - at))).clamp(0.0, 1.0);

  /// 0 when the section first appears, 1 when it has left.
  double get through =>
      ((viewport - top) / (viewport + height)).clamp(0.0, 1.0);
}

/// Rebuilds its child with its [Track] while it is near the viewport.
class ScrollTrack extends StatefulWidget {
  final Widget Function(BuildContext context, Track track) builder;
  const ScrollTrack({super.key, required this.builder});

  @override
  State<ScrollTrack> createState() => _ScrollTrackState();
}

class _ScrollTrackState extends State<ScrollTrack> {
  ScrollController? _controller;
  bool _near = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = ScrollScope.of(context);
    if (next != _controller) {
      _controller?.removeListener(_onScroll);
      _controller = next..addListener(_onScroll);
    }
  }

  @override
  void dispose() {
    _controller?.removeListener(_onScroll);
    super.dispose();
  }

  Track _measure() {
    final vh = context.mounted ? MediaQuery.sizeOf(context).height : 0.0;
    final top = contentTopOf(context);
    final box = context.findRenderObject() as RenderBox?;
    if (top == null || !_controller!.hasClients) return Track(vh * 2, 1, vh);
    return Track(top - _controller!.offset, box!.size.height, vh);
  }

  void _onScroll() {
    final t = _measure();
    final near =
        t.top < t.viewport * 1.25 && t.top + t.height > -t.viewport * 0.25;
    if (near || _near) setState(() {});
    _near = near;
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _measure());
}

/// Holds a viewport-high child in place for [extra] pixels of scrolling and
/// reports how far through that hold the page is.
class Pinned extends StatelessWidget {
  final double extra;
  final Widget Function(BuildContext context, double scrolled) builder;
  const Pinned({super.key, required this.extra, required this.builder});

  @override
  Widget build(BuildContext context) {
    final vh = MediaQuery.sizeOf(context).height;
    return SizedBox(
      height: vh + extra,
      child: ScrollTrack(
        builder: (context, track) {
          final hold = (-track.top).clamp(0.0, extra);
          return Align(
            alignment: Alignment.topCenter,
            child: Transform.translate(
              offset: Offset(0, hold),
              child: SizedBox(
                height: vh,
                width: double.infinity,
                child: builder(context, hold),
              ),
            ),
          );
        },
      ),
    );
  }
}
