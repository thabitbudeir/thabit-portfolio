import '../../core/localization/localized_string.dart';

class PathStep {
  /// Null for something happening now whose start is not stated.
  final String? year;
  final LocalizedString title;
  final LocalizedString place;
  final LocalizedString body;
  final bool ongoing;

  /// When something that started in [year] ended, if it is over.
  final LocalizedString? until;
  final String? logo;

  const PathStep({
    this.year,
    required this.title,
    required this.place,
    required this.body,
    this.ongoing = false,
    this.until,
    this.logo,
  });
}

/// Oldest first.
const pathSteps = [
  PathStep(
    year: '2021',
    ongoing: true,
    logo: 'assets/logos/aspu.png',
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
    until: LocalizedString(en: 'June 2026', ar: 'حزيران 2026', de: 'Juni 2026'),
    logo: 'assets/logos/hussainiyah_committee.png',
    title: LocalizedString(
      en: 'Volunteer developer',
      ar: 'مطوّر متطوّع',
      de: 'Ehrenamtlicher Entwickler',
    ),
    place: LocalizedString(
      en: 'Community Development Committee, Al-Husseiniyah camp',
      ar: 'لجنة التنمية المجتمعية، مخيم الحسينية',
      de: 'Komitee für Gemeindeentwicklung, Lager Al-Husseiniyah',
    ),
    body: LocalizedString(
      en: 'Worked on a population statistics platform and mobile apps, and checked the data that went into them.',
      ar: 'عملت على منصة إحصاء سكاني وتطبيقات جوال، ودقّقت البيانات التي تدخل إليها.',
      de: 'Arbeit an einer Plattform für Bevölkerungsstatistik und an mobilen Apps, inklusive Prüfung der Daten.',
    ),
  ),
  PathStep(
    year: '2026',
    logo: 'assets/logos/unrwa.png',
    title: LocalizedString(
      en: 'Mobile development with Flutter',
      ar: 'تطوير تطبيقات الموبايل باستخدام Flutter',
      de: 'Mobile Entwicklung mit Flutter',
    ),
    place: LocalizedString(
      en: 'UNRWA, Damascus Training Center',
      ar: 'الأونروا، معهد تدريب دمشق',
    ),
    body: LocalizedString(
      en: 'A 100-hour course, completed in September with an Excellent grade.',
      ar: 'دورة من 100 ساعة، أنهيتها في أيلول بتقدير ممتاز.',
      de: 'Ein Kurs über 100 Stunden, im September mit der Note „Excellent“ abgeschlossen.',
    ),
  ),
  PathStep(
    ongoing: true,
    logo: 'assets/logos/gapar.png',
    title: LocalizedString(
      en: 'Member of the Projects Department',
      ar: 'عضو في قسم المشاريع',
      de: 'Mitglied der Projektabteilung',
    ),
    place: LocalizedString(
      en: 'General Authority for Palestinian Arab Refugees',
      ar: 'الهيئة العامة للاجئين الفلسطينيين العرب (GAPAR)',
    ),
    body: LocalizedString(
      en: 'My current job, as a software developer and AI specialist. I develop the authority\'s systems and fix their errors.',
      ar: 'عملي الحالي، مطوّر برمجيات ومختص ذكاء اصطناعي. أطوّر أنظمة الهيئة وأصلح أخطاءها.',
      de: 'Meine aktuelle Stelle, in Softwareentwicklung und KI. Ich entwickle die Systeme der Behörde weiter und behebe Fehler.',
    ),
  ),
  PathStep(
    ongoing: true,
    logo: 'assets/logos/unrwa.png',
    title: LocalizedString(
      en: 'English course, level B2',
      ar: 'دورة لغة إنكليزية، مستوى B2',
      de: 'Englischkurs, Niveau B2',
    ),
    place: LocalizedString(en: 'UNRWA', ar: 'الأونروا'),
    body: LocalizedString(
      en: 'In training now.',
      ar: 'متدرّب حالياً.',
      de: 'Läuft derzeit.',
    ),
  ),
];
