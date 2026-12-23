import '../../core/localization/localized_string.dart';

class PathStep {
  final String year;
  final LocalizedString title;
  final LocalizedString place;
  final LocalizedString body;
  final bool ongoing;
  final String? logo;

  const PathStep({
    required this.year,
    required this.title,
    required this.place,
    required this.body,
    this.ongoing = false,
    this.logo,
  });
}

/// Oldest first.
const pathSteps = [
  PathStep(
    year: '2021',
    ongoing: true,
    logo: 'assets/logos/sham_university.png',
    title: LocalizedString(
      en: 'Informatics engineering, AI specialisation',
      ar: 'هندسة معلوماتية، تخصص ذكاء اصطناعي',
      de: 'Informatikstudium, Schwerpunkt KI',
    ),
    place: LocalizedString(
      en: 'Al-Sham Private University',
      ar: 'جامعة الشام الخاصة',
    ),
    body: LocalizedString(
      en: 'Bachelor degree in progress.',
      ar: 'دراسة البكالوريوس مستمرة.',
      de: 'Laufendes Bachelorstudium.',
    ),
  ),
  PathStep(
    year: '2023',
    logo: 'assets/logos/unrwa.png',
    title: LocalizedString(
      en: 'UI/UX design programme',
      ar: 'برنامج تصميم UI/UX',
      de: 'UI/UX-Design-Programm',
    ),
    place: LocalizedString(en: 'UNRWA', ar: 'الأونروا'),
    body: LocalizedString(
      en: 'Three months of user research, wireframes, prototyping and design systems. Completed with an Excellent grade.',
      ar: 'ثلاثة أشهر من أبحاث المستخدم والنماذج الأولية وأنظمة التصميم، انتهت بتقدير ممتاز.',
      de: 'Drei Monate Nutzerforschung, Wireframes, Prototyping und Designsysteme. Mit der Note „Excellent“ abgeschlossen.',
    ),
  ),
  PathStep(
    year: '2025',
    ongoing: true,
    title: LocalizedString(
      en: 'Volunteer developer',
      ar: 'مطوّر متطوّع',
      de: 'Ehrenamtlicher Entwickler',
    ),
    place: LocalizedString(
      en: 'Local Development Committee',
      ar: 'لجنة التنمية المحلية',
    ),
    body: LocalizedString(
      en: 'Building a population statistics platform and mobile apps, and checking the data that goes into them.',
      ar: 'بناء منصة إحصاء سكاني وتطبيقات جوال، وتدقيق البيانات التي تدخل إليها.',
      de: 'Aufbau einer Plattform für Bevölkerungsstatistik und mobiler Apps, inklusive Prüfung der Daten.',
    ),
  ),
  PathStep(
    year: '2026',
    ongoing: true,
    logo: 'assets/logos/unrwa.png',
    title: LocalizedString(
      en: 'Flutter developer trainee',
      ar: 'متدرّب مطوّر Flutter',
      de: 'Flutter-Entwickler in Ausbildung',
    ),
    place: LocalizedString(en: 'UNRWA', ar: 'الأونروا'),
    body: LocalizedString(
      en: 'Hands-on Flutter training, working toward the completion certificate.',
      ar: 'تدريب عملي على Flutter، وأعمل على إتمامه والحصول على شهادته.',
      de: 'Praktisches Flutter-Training mit dem Ziel des Abschlusszertifikats.',
    ),
  ),
];
