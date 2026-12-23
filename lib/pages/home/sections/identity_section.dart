import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/ink/ink_field.dart';
import '../../../core/localization/app_strings.dart';
import '../../../core/scroll/scroll_track.dart';
import '../../../core/theme/ink_theme.dart';
import '../../../core/widgets/ink_button.dart';
import '../../identity/identity_page.dart';
import 'section.dart';

/// The scanned signature turns into the monogram under the visitor's hand.
class IdentitySection extends StatelessWidget {
  const IdentitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(AppStrings.identityTitle, body: AppStrings.identityBody),
          const SizedBox(height: 20),
          ScrollTrack(
            builder: (context, track) => SignatureMorph(
              active:
                  track.top < track.viewport && track.top + track.height > 0,
            ),
          ),
          const SizedBox(height: 28),
          InkButton(
            label: AppStrings.identityOpen,
            filled: false,
            onTap: (at) => openIdentity(context, at),
          ),
        ],
      ),
    );
  }
}

class SignatureMorph extends StatefulWidget {
  final bool active;
  const SignatureMorph({super.key, this.active = true});

  @override
  State<SignatureMorph> createState() => _SignatureMorphState();
}

class _SignatureMorphState extends State<SignatureMorph> {
  final _pointer = ValueNotifier<Offset?>(null);
  double _t = 0;

  @override
  void dispose() {
    _pointer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    final label = context.body(
      size: 16,
      color: c.text,
      weight: FontWeight.w400,
    );
    return Column(
      children: [
        LayoutBuilder(
          builder: (context, box) {
            final w = box.maxWidth;
            final h = math.min(w * 0.72, math.min(context.vh * 0.5, 560.0));
            final center = Offset(w / 2, h / 2);
            return MouseRegion(
              onHover: (e) => _pointer.value = e.localPosition,
              onExit: (_) => _pointer.value = null,
              child: SizedBox(
                height: h,
                width: w,
                child: InkField(
                  active: widget.active,
                  pointer: _pointer,
                  color: c.ink,
                  phase: _t,
                  poses: [
                    InkPose(
                      InkShape.signature,
                      center,
                      math.min(w * 0.96, h * 1.9),
                    ),
                    InkPose(InkShape.monogram, center, math.min(w, h) * 0.96),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Row(
            children: [
              Text(AppStrings.identityInk, style: label),
              const SizedBox(width: 18),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 4,
                    activeTrackColor: c.ink,
                    inactiveTrackColor: c.line,
                    thumbColor: c.ink,
                    overlayColor: c.ink.withValues(alpha: 0.16),
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 16,
                      elevation: 0,
                      pressedElevation: 0,
                    ),
                  ),
                  child: Semantics(
                    label: AppStrings.identityBody,
                    child: Slider(
                      value: _t,
                      onChanged: (v) => setState(() => _t = v),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Text(AppStrings.identitySystem, style: label),
            ],
          ),
        ),
      ],
    );
  }
}
