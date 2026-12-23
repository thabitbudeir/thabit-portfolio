import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../localization/app_strings.dart';
import '../theme/ink_theme.dart';
import 'pressable.dart';

typedef LightboxItem = ({String asset, String caption});

/// Full-size viewer with arrow keys, swipe and pinch to zoom.
Future<void> showLightbox(
  BuildContext context,
  List<LightboxItem> items, {
  int start = 0,
}) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: AppStrings.close,
    barrierColor: const Color(0xF20B0922),
    transitionDuration: const Duration(milliseconds: 220),
    transitionBuilder: (_, a, _, child) => FadeTransition(
      opacity: a,
      child: ScaleTransition(
        scale: Tween(
          begin: 0.96,
          end: 1.0,
        ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: child,
      ),
    ),
    pageBuilder: (_, _, _) => _Lightbox(items: items, start: start),
  );
}

class _Lightbox extends StatefulWidget {
  final List<LightboxItem> items;
  final int start;
  const _Lightbox({required this.items, required this.start});

  @override
  State<_Lightbox> createState() => _LightboxState();
}

class _LightboxState extends State<_Lightbox> {
  late final _pages = PageController(initialPage: widget.start);
  late int _at = widget.start;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int step) {
    final to = (_at + step).clamp(0, widget.items.length - 1);
    if (to == _at) return;
    _pages.animateToPage(
      to,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final many = widget.items.length > 1;
    final forward = AppStrings.isRTL ? -1 : 1;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowRight): () =>
            _go(forward),
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () =>
            _go(-forward),
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).pop(),
      },
      child: Focus(
        autofocus: true,
        child: Material(
          type: MaterialType.transparency,
          child: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 14, 14, 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.items[_at].caption,
                          style: context.body(
                            size: 16,
                            color: Colors.white,
                            weight: FontWeight.w400,
                          ),
                        ),
                      ),
                      if (many)
                        Text(
                          '${_at + 1} / ${widget.items.length}',
                          textDirection: TextDirection.ltr,
                          style: context.body(size: 14, color: Colors.white70),
                        ),
                      const SizedBox(width: 12),
                      RoundIcon(
                        icon: Icons.close_rounded,
                        label: AppStrings.close,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pages,
                    itemCount: widget.items.length,
                    onPageChanged: (i) => setState(() => _at = i),
                    itemBuilder: (_, i) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: InteractiveViewer(
                        maxScale: 5,
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              widget.items[i].asset,
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.medium,
                              semanticLabel: widget.items[i].caption,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: many
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            RoundIcon(
                              icon: Icons.arrow_back_rounded,
                              label: AppStrings.previous,
                              onTap: () => _go(-1),
                              dim: _at == 0,
                            ),
                            const SizedBox(width: 12),
                            RoundIcon(
                              icon: Icons.arrow_forward_rounded,
                              label: AppStrings.next,
                              onTap: () => _go(1),
                              dim: _at == widget.items.length - 1,
                            ),
                          ],
                        )
                      : const SizedBox(height: 8),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Round icon control for dark surfaces.
class RoundIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool dim;
  final Color color;
  const RoundIcon({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.dim = false,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Pressable(
        label: label,
        onTap: onTap,
        focusColor: color,
        builder: (context, active, _) => AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: active ? 0.22 : 0.08),
          ),
          child: Icon(
            icon,
            size: 20,
            color: color.withValues(alpha: dim ? 0.35 : 1),
          ),
        ),
      ),
    );
  }
}
