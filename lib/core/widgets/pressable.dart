import 'package:flutter/material.dart';

/// Hover, focus, press and keyboard activation for custom controls.
class Pressable extends StatefulWidget {
  final VoidCallback onTap;
  final String? label;
  final bool? selected;
  final void Function(bool)? onHover;
  final double focusRadius;
  final Color? focusColor;
  final Widget Function(BuildContext context, bool active, Offset? pointer)
  builder;

  const Pressable({
    super.key,
    required this.onTap,
    required this.builder,
    this.label,
    this.selected,
    this.onHover,
    this.focusRadius = 999,
    this.focusColor,
  });

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _hover = false;
  bool _focus = false;
  Offset? _at;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: widget.label,
      selected: widget.selected,
      excludeSemantics: widget.label != null,
      onTap: widget.onTap,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onTap();
              return null;
            },
          ),
        },
        child: MouseRegion(
          onEnter: (e) {
            setState(() {
              _hover = true;
              _at = e.localPosition;
            });
            widget.onHover?.call(true);
          },
          onExit: (e) {
            setState(() {
              _hover = false;
              _at = e.localPosition;
            });
            widget.onHover?.call(false);
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onTap,
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(widget.focusRadius),
                  side: _focus
                      ? BorderSide(
                          color:
                              widget.focusColor ??
                              Theme.of(context).colorScheme.primary,
                          width: 3,
                          strokeAlign: 3,
                        )
                      : BorderSide.none,
                ),
              ),
              child: widget.builder(context, _hover || _focus, _at),
            ),
          ),
        ),
      ),
    );
  }
}
