import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/ink_theme.dart';
import '../../../core/utils/links.dart';
import '../../../core/widgets/ink_button.dart';
import '../../../core/widgets/pressable.dart';
import 'section.dart';

/// The page started with a signature, so it ends with a sheet two people sign.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final links = [
      (AppStrings.email, Links.email, 'mailto:${Links.email}'),
      (AppStrings.phone, '+963 954 429 747', 'tel:${Links.phone}'),
      ('LinkedIn', 'thabit-budeir', Links.linkedin),
      ('GitHub', 'thabitbudeir', Links.github),
      ('Behance', 'thabitbudeir1', Links.behance),
      ('CV', 'PDF', Links.cv),
    ];
    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          AppStrings.contactTitle,
          body: AppStrings.contactBody,
          color: Colors.white,
          bodyColor: const Color(0xFFDAD8FF),
        ),
        SizedBox(height: context.compact ? 28 : 44),
        for (final (label, value, url) in links)
          _LinkRow(
            label: label,
            value: value,
            onTap: () => Links.open(context, url),
          ),
      ],
    );
    return Column(
      children: [
        Section(
          color: InkColors.flood,
          child: context.compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    intro,
                    const SizedBox(height: 48),
                    const _Agreement(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 10, child: intro),
                    SizedBox(width: context.fluid(0.05, 40, 90)),
                    Expanded(
                      flex: 9,
                      child: Transform.rotate(
                        angle: AppStrings.isRTL ? -0.022 : 0.022,
                        child: const _Agreement(),
                      ),
                    ),
                  ],
                ),
        ),
        Container(
          width: double.infinity,
          color: InkColors.flood,
          padding: EdgeInsets.fromLTRB(context.gutter, 0, context.gutter, 104),
          child: Text(
            '© ${DateTime.now().year}  ${AppStrings.rights}',
            textAlign: TextAlign.center,
            style: context.body(size: 14, color: const Color(0xFFC6C3FF)),
          ),
        ),
      ],
    );
  }
}

class _LinkRow extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  const _LinkRow({
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Pressable(
      label: '$label: $value',
      focusColor: Colors.white,
      focusRadius: 12,
      onTap: onTap,
      builder: (context, active, _) => AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsetsDirectional.fromSTEB(active ? 16 : 0, 12, 12, 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: active ? 0.12 : 0),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 104,
              child: Text(
                label,
                style: context.body(size: 16, color: const Color(0xFFDAD8FF)),
              ),
            ),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    textDirection: TextDirection.ltr,
                    style: context.body(
                      size: 17,
                      color: Colors.white,
                      weight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            Icon(
              AppStrings.isRTL
                  ? Icons.north_west_rounded
                  : Icons.north_east_rounded,
              size: 18,
              color: Colors.white.withValues(alpha: active ? 1 : 0.55),
            ),
          ],
        ),
      ),
    );
  }
}

class _Agreement extends StatefulWidget {
  const _Agreement();

  @override
  State<_Agreement> createState() => _AgreementState();
}

class _AgreementState extends State<_Agreement> {
  static const _ink = Color(0xFF3F39C0);
  static const _text = Color(0xFF16133A);
  final _strokes = <List<_Dot>>[];
  final _repaint = ValueNotifier(0);
  bool _signed = false;

  @override
  void dispose() {
    _repaint.dispose();
    super.dispose();
  }

  void _add(PointerEvent e, {bool start = false}) {
    if (start || _strokes.isEmpty) _strokes.add([]);
    final s = _strokes.last;
    final last = s.isEmpty ? null : s.last;
    var width = 3.6;
    if (last != null) {
      final d = (e.localPosition - last.at).distance;
      if (d < 1.2) return;
      final dt = math.max(1, (e.timeStamp - last.time).inMilliseconds);
      // Fast strokes run thin, slow ones let the ink pool.
      final target = (5.4 - d / dt * 1.9).clamp(1.5, 5.4);
      width = last.width + (target - last.width) * 0.3;
    }
    s.add(_Dot(e.localPosition, width, e.timeStamp));
    _repaint.value++;
  }

  @override
  Widget build(BuildContext context) {
    final line = Container(height: 1.5, color: const Color(0x4016133A));
    final small = context.body(size: 14.5, color: const Color(0xFF55537A));
    return Container(
      padding: EdgeInsets.all(context.compact ? 22 : 40),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFF),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x59090633),
            blurRadius: 60,
            offset: Offset(0, 30),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Image.asset(
              'assets/ink/signature.png',
              height: 104,
              color: _ink,
              filterQuality: FilterQuality.medium,
              semanticLabel: 'Thabit Budeir',
            ),
          ),
          line,
          const SizedBox(height: 8),
          Text(
            AppStrings.get('Thabit Budeir', 'ثابت بدير', 'Thabit Budeir'),
            style: small,
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 168,
            child: Stack(
              children: [
                if (!_signed)
                  Align(
                    alignment: const Alignment(0, 0.3),
                    child: Text(
                      AppStrings.signHere,
                      style: context.display(
                        22,
                        color: const Color(0x5916133A),
                        weight: FontWeight.w400,
                      ),
                    ),
                  ),
                Positioned.fill(
                  child: RawGestureDetector(
                    // Wins over page scrolling, so a finger can sign too.
                    gestures: {
                      EagerGestureRecognizer:
                          GestureRecognizerFactoryWithHandlers<
                            EagerGestureRecognizer
                          >(EagerGestureRecognizer.new, (_) {}),
                    },
                    child: MouseRegion(
                      cursor: SystemMouseCursors.precise,
                      child: Listener(
                        behavior: HitTestBehavior.opaque,
                        onPointerDown: (e) => _add(e, start: true),
                        onPointerMove: _add,
                        onPointerUp: (_) {
                          if (_strokes.isEmpty) return;
                          if (_strokes.last.length < 3) {
                            _strokes.removeLast();
                            _repaint.value++;
                          } else if (!_signed) {
                            setState(() => _signed = true);
                          }
                        },
                        child: ClipRect(
                          child: CustomPaint(
                            painter: _SignPainter(_strokes, _repaint, _ink),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          line,
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  _signed ? AppStrings.signed : AppStrings.signStays,
                  style: small.copyWith(color: _signed ? _text : null),
                ),
              ),
              if (_signed)
                TextButton(
                  onPressed: () => setState(() {
                    _strokes.clear();
                    _signed = false;
                    _repaint.value++;
                  }),
                  child: Text(
                    AppStrings.clear,
                    style: small.copyWith(color: _ink),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          InkButton(
            label: AppStrings.writeMe,
            icon: Icons.mail_outline_rounded,
            color: _ink,
            onColor: Colors.white,
            onTap: (_) => Links.open(context, 'mailto:${Links.email}'),
          ),
        ],
      ),
    );
  }
}

class _Dot {
  final Offset at;
  final double width;
  final Duration time;
  const _Dot(this.at, this.width, this.time);
}

class _SignPainter extends CustomPainter {
  final List<List<_Dot>> strokes;
  final Color color;
  _SignPainter(this.strokes, Listenable repaint, this.color)
    : super(repaint: repaint);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (final s in strokes) {
      for (var i = 1; i < s.length; i++) {
        final a = i > 1 ? (s[i - 2].at + s[i - 1].at) / 2 : s[0].at;
        final b = (s[i - 1].at + s[i].at) / 2;
        final path = Path()
          ..moveTo(a.dx, a.dy)
          ..quadraticBezierTo(s[i - 1].at.dx, s[i - 1].at.dy, b.dx, b.dy);
        canvas.drawPath(path, p..strokeWidth = s[i].width);
      }
    }
  }

  @override
  bool shouldRepaint(_SignPainter old) => true;
}
