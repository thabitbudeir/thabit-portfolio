import 'package:flutter/material.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/theme/ink_theme.dart';
import '../../../core/widgets/pressable.dart';
import '../../../data/topsis.dart';
import 'section.dart';

typedef _Bid = ({
  String en,
  String ar,
  int price,
  int days,
  int quality,
  int past,
});

const _bids = <_Bid>[
  (en: 'Cedar', ar: 'الأرز', price: 118, days: 90, quality: 72, past: 9),
  (en: 'Jasmine', ar: 'الياسمين', price: 142, days: 60, quality: 88, past: 14),
  (en: 'Olive', ar: 'الزيتون', price: 96, days: 120, quality: 61, past: 4),
  (en: 'Barada', ar: 'بردى', price: 131, days: 75, quality: 81, past: 22),
  (en: 'Qasioun', ar: 'قاسيون', price: 109, days: 105, quality: 84, past: 7),
];

/// The ranking method of AURIX, live: weights on one side, bids that change
/// places on the other.
class EngineSection extends StatefulWidget {
  const EngineSection({super.key});

  @override
  State<EngineSection> createState() => _EngineSectionState();
}

class _EngineSectionState extends State<EngineSection> {
  List<double> _w = [5, 5, 5, 5];

  static const _presets = [
    [5.0, 5.0, 5.0, 5.0],
    [10.0, 3.0, 2.0, 1.0],
    [2.0, 10.0, 3.0, 2.0],
    [1.0, 2.0, 10.0, 5.0],
  ];

  bool _is(List<double> p) =>
      [for (var i = 0; i < 4; i++) p[i] == _w[i]].every((v) => v);

  @override
  Widget build(BuildContext context) {
    final scores = topsis(
      matrix: [
        for (final b in _bids)
          [
            b.price.toDouble(),
            b.days.toDouble(),
            b.quality.toDouble(),
            b.past.toDouble(),
          ],
      ],
      weights: _w,
      benefit: const [false, false, true, true],
    );
    final order = List.generate(_bids.length, (i) => i)
      ..sort((a, b) => scores[b].compareTo(scores[a]));

    final names = [
      AppStrings.critPrice,
      AppStrings.critDays,
      AppStrings.critQuality,
      AppStrings.critExperience,
    ];
    final presetNames = [
      AppStrings.presetBalanced,
      AppStrings.presetCheap,
      AppStrings.presetFast,
      AppStrings.presetQuality,
    ];

    final controls = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < 4; i++)
          _Weight(
            label: names[i],
            value: _w[i],
            onChanged: (v) => setState(() => _w = [..._w]..[i] = v),
          ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < 4; i++)
              Choice(
                label: presetNames[i],
                selected: _is(_presets[i]),
                onTap: () => setState(() => _w = [..._presets[i]]),
              ),
          ],
        ),
      ],
    );

    final row = context.compact ? 98.0 : 92.0;
    final ranking = SizedBox(
      height: row * _bids.length,
      child: Stack(
        children: [
          for (var i = 0; i < _bids.length; i++)
            AnimatedPositioned(
              key: ValueKey(i),
              duration: Duration(milliseconds: context.calm ? 0 : 620),
              curve: Curves.easeOutBack,
              top: order.indexOf(i) * row,
              left: 0,
              right: 0,
              height: row - 10,
              child: _BidRow(
                bid: _bids[i],
                rank: order.indexOf(i) + 1,
                score: scores[i],
              ),
            ),
        ],
      ),
    );

    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(AppStrings.engineTitle, body: AppStrings.engineBody),
          SizedBox(height: context.compact ? 36 : 64),
          if (context.compact) ...[
            controls,
            const SizedBox(height: 32),
            ranking,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: controls),
                const SizedBox(width: 72),
                Expanded(flex: 8, child: ranking),
              ],
            ),
          const SizedBox(height: 20),
          Text(AppStrings.engineNote, style: context.body(size: 14)),
        ],
      ),
    );
  }
}

class _Weight extends StatelessWidget {
  final String label;
  final double value;
  final ValueChanged<double> onChanged;
  const _Weight({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: context.body(
                    size: 17,
                    color: c.text,
                    weight: FontWeight.w400,
                  ),
                ),
              ),
              Text(
                value.round().toString(),
                style: context.display(22, color: c.ink),
              ),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 12,
              padding: EdgeInsets.zero,
              activeTrackColor: c.ink,
              inactiveTrackColor: c.line,
              activeTickMarkColor: Colors.transparent,
              inactiveTickMarkColor: Colors.transparent,
              thumbColor: c.ink,
              overlayColor: c.ink.withValues(alpha: 0.16),
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 14,
                elevation: 0,
                pressedElevation: 0,
              ),
              trackShape: const RoundedRectSliderTrackShape(),
              showValueIndicator: ShowValueIndicator.never,
            ),
            child: Semantics(
              label: label,
              child: Slider(
                value: value,
                max: 10,
                divisions: 10,
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BidRow extends StatelessWidget {
  final _Bid bid;
  final int rank;
  final double score;
  const _BidRow({required this.bid, required this.rank, required this.score});

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    final first = rank == 1;
    final fg = first ? c.onInk : c.text;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: score),
      duration: Duration(milliseconds: context.calm ? 0 : 520),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: first ? c.ink : c.sheet,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: v.clamp(0.0, 1.0),
                child: ColoredBox(
                  color: first
                      ? c.onInk.withValues(alpha: 0.14)
                      : c.ink.withValues(alpha: 0.10),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  SizedBox(
                    width: 38,
                    child: Text('$rank', style: context.display(28, color: fg)),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.get(bid.en, bid.ar, bid.en),
                          style: context.body(
                            size: 18,
                            color: fg,
                            weight: FontWeight.w500,
                            height: 1.35,
                          ),
                        ),
                        Text(
                          AppStrings.bidLine(
                            bid.price,
                            bid.days,
                            bid.quality,
                            bid.past,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: context.body(
                            size: context.compact ? 12.5 : 14,
                            color: fg.withValues(alpha: 0.9),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    (v * 100).round().toString(),
                    style: context.display(
                      context.compact ? 30 : 38,
                      color: fg,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A pill the visitor can choose. Shared with the skills section.
class Choice extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const Choice({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    return Pressable(
      label: label,
      selected: selected,
      onTap: onTap,
      builder: (context, active, _) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
        decoration: BoxDecoration(
          color: selected
              ? c.ink
              : c.ink.withValues(alpha: active ? 0.18 : 0.09),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: context.body(
            size: 15,
            height: 1.35,
            weight: FontWeight.w400,
            color: selected ? c.onInk : c.text,
          ),
        ),
      ),
    );
  }
}
