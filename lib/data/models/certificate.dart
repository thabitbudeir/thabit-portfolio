import '../../core/localization/localized_string.dart';

class Certificate {
  final LocalizedString title;
  final LocalizedString organization;
  final LocalizedString detail;
  final String imageUrl;

  const Certificate({
    required this.title,
    required this.organization,
    required this.detail,
    required this.imageUrl,
  });
}

/// Titles, issuers and dates are copied from the certificates themselves.
const certificates = [
  Certificate(
    title: LocalizedString(
      en: 'Mobile Development Flutter',
      ar: 'تطوير تطبيقات الموبايل باستخدام Flutter',
    ),
    organization: LocalizedString(en: 'UNRWA', ar: 'الأونروا'),
    detail: LocalizedString(
      en: '100 hours, graded Excellent, 15 September 2026',
      ar: '100 ساعة، بتقدير ممتاز، 15 أيلول 2026',
      de: '100 Stunden, Note „Excellent“, 15. September 2026',
    ),
    imageUrl: 'assets/shots/cert_flutter.webp',
  ),
  Certificate(
    title: LocalizedString(en: 'Claude 101', ar: 'Claude 101'),
    organization: LocalizedString(en: 'Anthropic', ar: 'Anthropic'),
    detail: LocalizedString(
      en: '17 March 2026',
      ar: '17 آذار 2026',
      de: '17. März 2026',
    ),
    imageUrl: 'assets/shots/cert_claude101.webp',
  ),
  Certificate(
    title: LocalizedString(
      en: 'Claude Code in Action',
      ar: 'Claude Code in Action',
    ),
    organization: LocalizedString(en: 'Anthropic', ar: 'Anthropic'),
    detail: LocalizedString(
      en: '9 March 2026',
      ar: '9 آذار 2026',
      de: '9. März 2026',
    ),
    imageUrl: 'assets/shots/cert_claude_code.webp',
  ),
  Certificate(
    title: LocalizedString(en: 'UI/UX design', ar: 'تصميم UI/UX'),
    organization: LocalizedString(en: 'UNRWA', ar: 'الأونروا'),
    detail: LocalizedString(
      en: '100 hours, graded Excellent, 2023',
      ar: '100 ساعة، بتقدير ممتاز، 2023',
      de: '100 Stunden, Note „Excellent“, 2023',
    ),
    imageUrl: 'assets/shots/cert_uiux.webp',
  ),
  Certificate(
    title: LocalizedString(
      en: 'Programming Foundations, Level 1',
      ar: 'أساسيات البرمجة، المستوى الأول',
    ),
    organization: LocalizedString(
      en: 'Programming Advices',
      ar: 'Programming Advices',
    ),
    detail: LocalizedString(
      en: '2 February 2026',
      ar: '2 شباط 2026',
      de: '2. Februar 2026',
    ),
    imageUrl: 'assets/shots/cert_programming_advices.webp',
  ),
  Certificate(
    title: LocalizedString(
      en: 'Computer Essentials (ICDL Base)',
      ar: 'أساسيات الحاسوب (ICDL Base)',
    ),
    organization: LocalizedString(en: 'Edraak', ar: 'إدراك'),
    detail: LocalizedString(en: '2026', ar: '2026'),
    imageUrl: 'assets/shots/cert_computer_essentials.webp',
  ),
];
