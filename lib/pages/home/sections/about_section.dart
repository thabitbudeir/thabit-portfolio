import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/scroll/scroll_track.dart';
import '../../../core/theme/ink_theme.dart';
import 'section.dart';

/// A statement that is inked in word by word as it is scrolled through.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final now = [
      (AppStrings.nowBuilding, AppStrings.nowBuildingV),
      (AppStrings.nowLearning, AppStrings.nowLearningV),
      (AppStrings.nowExploring, AppStrings.nowExploringV),
      (AppStrings.nowOpen, AppStrings.nowOpenV),
    ];
    final items = [
      for (final (k, v) in now)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              k,
              style: context.body(
                size: 15,
                color: context.ink.ink,
                weight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              v,
              style: context.body(
                size: 17,
                color: context.ink.text,
                weight: FontWeight.w400,
                height: 1.55,
              ),
            ),
          ],
        ),
    ];
    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScrollTrack(
            builder: (context, track) {
              final words = AppStrings.aboutStatement.split(' ');
              final start = track.viewport * 0.86;
              final span = track.height + track.viewport * 0.36;
              final t = context.calm
                  ? 1.0
                  : ((start - track.top) / span).clamp(0.0, 1.0);
              final head = t * (words.length + 6);
              final wet = context.ink.text;
              return Text.rich(
                TextSpan(
                  children: [
                    for (var i = 0; i < words.length; i++)
                      TextSpan(
                        text: i == 0 ? words[i] : ' ${words[i]}',
                        style: TextStyle(
                          color: wet.withValues(
                            alpha:
                                0.16 + 0.84 * ((head - i) / 6).clamp(0.0, 1.0),
                          ),
                        ),
                      ),
                  ],
                ),
                semanticsLabel: AppStrings.aboutStatement,
                style: context
                    .display(
                      context.fluid(0.022, 19, 32),
                      weight: FontWeight.w400,
                    )
                    .copyWith(height: AppStrings.isRTL ? 1.7 : 1.34),
              );
            },
          ),
          SizedBox(height: context.compact ? 40 : 64),
          if (context.compact)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final i in items)
                  Padding(padding: const EdgeInsets.only(bottom: 26), child: i),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final i in items)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(end: 36),
                      child: i,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
