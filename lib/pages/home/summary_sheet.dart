import 'package:flutter/material.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/ink_theme.dart';
import '../../core/utils/links.dart';
import '../../core/widgets/ink_button.dart';

/// Everything a recruiter needs on one card.
Future<void> showSummary(BuildContext context) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: AppStrings.close,
    barrierColor: const Color(0x990B0922),
    transitionDuration: const Duration(milliseconds: 260),
    transitionBuilder: (_, a, _, child) => FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, 0.05),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: child,
      ),
    ),
    pageBuilder: (_, _, _) => const _Summary(),
  );
}

class _Summary extends StatelessWidget {
  const _Summary();

  @override
  Widget build(BuildContext context) {
    final c = context.ink;
    final rows = [
      (AppStrings.nowOpen, AppStrings.nowOpenV),
      (
        AppStrings.sumStack,
        'Flutter, Dart, GetX, Laravel, PHP, MySQL, PostgreSQL, Firebase, Figma',
      ),
      (
        AppStrings.sumFlagship,
        AppStrings.get(
          'AURIX, a tender system with OCR and AHP + TOPSIS ranking',
          'أوريكس، نظام مناقصات مع OCR وترتيب AHP + TOPSIS',
          'AURIX, ein Ausschreibungssystem mit OCR und AHP + TOPSIS',
        ),
      ),
      (
        AppStrings.sumNow,
        AppStrings.get(
          'Software developer and AI specialist at GAPAR, in charge of four live platforms, B2 English course at UNRWA, volunteer developer at the Community Development Committee in Al-Husseiniyah camp',
          'مطوّر برمجيات ومختص ذكاء اصطناعي في الهيئة العامة للاجئين الفلسطينيين العرب، ومسؤول عن أربع منصات عاملة فيها، وأتدرّب على الإنكليزية مستوى B2 في الأونروا، ومطوّر متطوّع في لجنة التنمية المجتمعية في مخيم الحسينية',
          'Softwareentwicklung und KI bei GAPAR, verantwortlich für vier Plattformen, Englischkurs B2 bei UNRWA, ehrenamtlicher Entwickler im Komitee für Gemeindeentwicklung in Al-Husseiniyah',
        ),
      ),
      (
        AppStrings.sumStudy,
        AppStrings.get(
          'Informatics engineering (AI), Al-Sham Private University, since 2021',
          'هندسة معلوماتية (ذكاء اصطناعي)، جامعة الشام الخاصة، منذ 2021',
          'Informatik (KI), Al-Sham Private University, seit 2021',
        ),
      ),
    ];
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Material(
              color: c.sheet,
              borderRadius: BorderRadius.circular(24),
              child: Padding(
                padding: EdgeInsets.all(context.compact ? 24 : 40),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            AppStrings.get(
                              'Thabit Budeir',
                              'ثابت بدير',
                              'Thabit Budeir',
                            ),
                            style: context.display(context.compact ? 25 : 31),
                          ),
                        ),
                        IconButton(
                          autofocus: true,
                          tooltip: AppStrings.close,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: Icon(Icons.close_rounded, color: c.soft),
                        ),
                      ],
                    ),
                    Text(
                      AppStrings.sumRole,
                      style: context.body(
                        size: 18,
                        color: c.ink,
                        weight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 26),
                    for (final (k, v) in rows)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Flex(
                          direction: context.compact
                              ? Axis.vertical
                              : Axis.horizontal,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 150,
                              child: Text(k, style: context.body(size: 15)),
                            ),
                            Flexible(
                              fit: FlexFit.loose,
                              child: Text(
                                v,
                                style: context.body(
                                  size: 16,
                                  color: c.text,
                                  weight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        InkButton(
                          label: AppStrings.openCv,
                          onTap: (_) => Links.open(context, Links.cv),
                        ),
                        InkButton(
                          label: AppStrings.writeMe,
                          filled: false,
                          onTap: (_) =>
                              Links.open(context, 'mailto:${Links.email}'),
                        ),
                        InkButton(
                          label: 'LinkedIn',
                          filled: false,
                          onTap: (_) => Links.open(context, Links.linkedin),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
