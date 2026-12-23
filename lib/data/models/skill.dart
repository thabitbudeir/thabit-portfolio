import '../../core/localization/localized_string.dart';

class Skill {
  final String id;
  final LocalizedString name;

  /// Ids of the projects it was used in.
  final Set<String> projects;
  const Skill(this.id, this.name, this.projects);
}

const skills = [
  Skill('flutter', LocalizedString(en: 'Flutter', ar: 'Flutter'), {
    'aurix', 'portfolio', 'nabdh', 'dashboard', //
  }),
  Skill('dart', LocalizedString(en: 'Dart', ar: 'Dart'), {
    'aurix', 'portfolio', 'nabdh', 'dashboard', //
  }),
  Skill('uiux', LocalizedString(en: 'UI/UX', ar: 'تصميم UI/UX'), {
    'aurix',
    'portfolio',
    'nabdh',
    'dashboard',
    'fodoora',
    'campaigns',
    'athar',
    'archive',
    'proposals',
  }),
  Skill('figma', LocalizedString(en: 'Figma', ar: 'Figma'), {
    'aurix', 'nabdh', 'dashboard', 'fodoora', //
  }),
  Skill('getx', LocalizedString(en: 'GetX', ar: 'GetX'), {'aurix'}),
  Skill('rest', LocalizedString(en: 'REST APIs', ar: 'REST APIs'), {
    'aurix', 'nabdh', 'archive', 'athar', //
  }),
  Skill('php', LocalizedString(en: 'PHP', ar: 'PHP'), {
    'campaigns', 'athar', 'archive', 'proposals', //
  }),
  Skill('laravel', LocalizedString(en: 'Laravel', ar: 'Laravel'), {'aurix'}),
  Skill('firebase', LocalizedString(en: 'Firebase', ar: 'Firebase'), {
    'aurix', 'nabdh', //
  }),
  Skill('postgres', LocalizedString(en: 'PostgreSQL', ar: 'PostgreSQL'), {
    'aurix', //
  }),
  Skill('mysql', LocalizedString(en: 'MySQL', ar: 'MySQL'), {
    'campaigns', 'athar', 'archive', 'proposals', //
  }),
  Skill('react', LocalizedString(en: 'React', ar: 'React'), {'archive'}),
  Skill(
    'decision',
    LocalizedString(
      en: 'Decision systems',
      ar: 'أنظمة القرار',
      de: 'Entscheidungssysteme',
    ),
    {'aurix'},
  ),
  Skill('ocr', LocalizedString(en: 'OCR', ar: 'OCR'), {'aurix'}),
  Skill('rag', LocalizedString(en: 'RAG', ar: 'RAG'), {}),
  Skill(
    'systems',
    LocalizedString(
      en: 'Design systems',
      ar: 'أنظمة التصميم',
      de: 'Designsysteme',
    ),
    {'aurix', 'portfolio', 'nabdh', 'dashboard', 'fodoora'},
  ),
  Skill('dio', LocalizedString(en: 'Dio', ar: 'Dio'), {}),
  Skill('git', LocalizedString(en: 'Git & GitHub', ar: 'Git & GitHub'), {
    'aurix', 'portfolio', 'nabdh', //
  }),
];
