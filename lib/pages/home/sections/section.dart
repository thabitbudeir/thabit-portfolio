import 'package:flutter/material.dart';

import '../../../core/theme/ink_theme.dart';

/// Horizontal gutters, a maximum width and the vertical rhythm of the page.
class Section extends StatelessWidget {
  final Widget child;
  final Color? color;
  const Section({super.key, required this.child, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: color,
      padding: EdgeInsets.symmetric(
        horizontal: context.gutter,
        vertical: context.compact ? 80 : 124,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1320),
          child: SizedBox(width: double.infinity, child: child),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? body;
  final Color? color;
  final Color? bodyColor;
  const SectionTitle(
    this.title, {
    super.key,
    this.body,
    this.color,
    this.bodyColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: context.display(
                context.fluid(0.052, 34, 80),
                color: color,
              ),
            ),
          ),
        ),
        if (body != null) ...[
          SizedBox(height: context.compact ? 16 : 24),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              body!,
              style: context.body(
                size: context.compact ? 16 : 18,
                color: bodyColor,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
