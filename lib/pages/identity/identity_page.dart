import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/ink/ink_route.dart';
import '../../core/localization/app_strings.dart';
import '../../core/scroll/scroll_track.dart';
import '../../core/theme/ink_theme.dart';
import '../../core/widgets/lightbox.dart';
import '../home/sections/identity_section.dart' show SignatureMorph;

void openIdentity(BuildContext context, Offset origin) {
  Navigator.of(context).push(
    InkRoute<void>(
      color: context.ink.paper,
      origin: origin,
      builder: (_) => const IdentityPage(),
    ),
  );
}

/// The story of the brand marks, told with the marks themselves.
class IdentityPage extends StatefulWidget {
  const IdentityPage({super.key});

  @override
  State<IdentityPage> createState() => _IdentityPageState();
}

class _IdentityPageState extends State<IdentityPage> {
  final _scroll = SmoothScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compact = context.compact;
    final gap = SizedBox(height: compact ? 64 : 120);
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).maybePop(),
      },
      child: PrimaryScrollController(
        controller: _scroll,
        child: Focus(
          autofocus: true,
          child: Scaffold(
            body: Stack(
              children: [
                SingleChildScrollView(
                  controller: _scroll,
                  physics: const ClampingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      context.gutter,
                      compact ? 96 : 110,
                      context.gutter,
                      120,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          AppStrings.identityTitle,
                          style: context.display(context.fluid(0.075, 42, 118)),
                        ),
                        const SizedBox(height: 12),
                        const SignatureMorph(),
                        gap,
                        _Pair(
                          _Text(
                            AppStrings.identityWhyTitle,
                            AppStrings.identityWhyBody,
                          ),
                          _Text(
                            AppStrings.identityMarkTitle,
                            AppStrings.identityMarkBody,
                          ),
                        ),
                        gap,
                        Text(
                          AppStrings.identityElements,
                          style: context.display(context.fluid(0.045, 32, 66)),
                        ),
                        const SizedBox(height: 32),
                        const _Marks(),
                        gap,
                        _Text(
                          AppStrings.identityColorTitle,
                          AppStrings.identityColorBody,
                        ),
                        const SizedBox(height: 32),
                        const _Swatches(),
                      ],
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: SafeArea(
                    minimum: const EdgeInsets.all(18),
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        color: InkColors.dock,
                        shape: BoxShape.circle,
                      ),
                      child: RoundIcon(
                        icon: Icons.close_rounded,
                        label: AppStrings.close,
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Pair extends StatelessWidget {
  final Widget a, b;
  const _Pair(this.a, this.b);

  @override
  Widget build(BuildContext context) => context.compact
      ? Column(children: [a, const SizedBox(height: 48), b])
      : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: a),
            const SizedBox(width: 80),
            Expanded(child: b),
          ],
        );
}

class _Text extends StatelessWidget {
  final String title, body;
  const _Text(this.title, this.body);

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: context.display(context.fluid(0.032, 26, 44))),
      const SizedBox(height: 14),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Text(
          body,
          style: context.body(size: context.compact ? 16.5 : 18),
        ),
      ),
    ],
  );
}

class _Marks extends StatelessWidget {
  const _Marks();

  @override
  Widget build(BuildContext context) {
    Widget mark(String asset, Color ground, Color ink, double height) =>
        Container(
          height: context.compact ? 220 : 340,
          color: ground,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(36),
          child: Image.asset(
            asset,
            height: height,
            color: ink,
            fit: BoxFit.contain,
            filterQuality: FilterQuality.medium,
            excludeFromSemantics: true,
          ),
        );
    final marks = [
      mark(
        'assets/ink/monogram.png',
        const Color(0xFF1A1D21),
        const Color(0xFFD5D7DC),
        150,
      ),
      mark(
        'assets/ink/name.png',
        const Color(0xFFF4F4F2),
        const Color(0xFF1A1D21),
        130,
      ),
      mark('assets/ink/signature.png', InkColors.flood, Colors.white, 170),
    ];
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: context.compact
          ? Column(children: marks)
          : Row(children: [for (final m in marks) Expanded(child: m)]),
    );
  }
}

class _Swatches extends StatelessWidget {
  const _Swatches();

  @override
  Widget build(BuildContext context) {
    final colors = [
      (AppStrings.colorCharcoal, '#1A1D21', const Color(0xFF1A1D21), true),
      (AppStrings.colorOffWhite, '#F4F4F2', const Color(0xFFF4F4F2), false),
      (AppStrings.colorSilver, '#B4B7BF', const Color(0xFFB4B7BF), false),
      (AppStrings.colorInk, '#4A45C8', const Color(0xFF4A45C8), true),
    ];
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: context.compact ? 300 : 260,
        child: Flex(
          direction: context.compact ? Axis.vertical : Axis.horizontal,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (name, hex, color, dark) in colors)
              Expanded(
                child: Container(
                  color: color,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 16,
                  ),
                  alignment: AlignmentDirectional.bottomStart,
                  child: Text(
                    '$name  $hex',
                    style: context.body(
                      size: 15,
                      weight: FontWeight.w400,
                      color: dark ? Colors.white : const Color(0xFF1A1D21),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
