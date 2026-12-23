import 'package:flutter/material.dart';

/// Lays [child] out at full width and shrinks it only if it would be taller
/// than the space it has. Keeps full-screen scenes intact on short screens.
class FitHeight extends StatelessWidget {
  final AlignmentDirectional alignment;
  final Widget child;
  const FitHeight({super.key, required this.alignment, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) => Align(
        alignment: alignment,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: alignment,
          child: SizedBox(width: box.maxWidth, child: child),
        ),
      ),
    );
  }
}
