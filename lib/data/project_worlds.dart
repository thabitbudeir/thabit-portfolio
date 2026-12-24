import 'package:flutter/material.dart';

import '../core/localization/localized_string.dart';
import 'models/project.dart';

/// How a project looks on this site: its own colours, screens and figures.
class ProjectWorld {
  final Color ground;
  final Color text;
  final Color accent;

  /// Text on top of [accent].
  final Color onAccent;
  final List<Shot> shots;
  final List<Fact> facts;

  /// Portrait screens need a narrower wall.
  final bool tall;

  /// The screens were taken with invented records, and the page says so.
  final bool demoData;
  const ProjectWorld({
    required this.ground,
    required this.text,
    required this.accent,
    required this.onAccent,
    required this.shots,
    required this.facts,
    this.tall = false,
    this.demoData = false,
  });

  static ProjectWorld of(Project p) => _worlds[p.id]!;
}

class Shot {
  final String asset;
  final LocalizedString caption;
  const Shot(this.asset, this.caption);
}

/// Figures come from the published case studies of each project.
class Fact {
  final String value;
  final LocalizedString label;
  const Fact(this.value, this.label);
}

const _worlds = <String, ProjectWorld>{
  'aurix': ProjectWorld(
    ground: Color(0xFF10296B),
    text: Color(0xFFFFFFFF),
    accent: Color(0xFFF0BC3C),
    onAccent: Color(0xFF10296B),
    shots: [
      Shot(
        'assets/shots/aurix_1.webp',
        LocalizedString(en: 'Cover', ar: 'الغلاف', de: 'Titelbild'),
      ),
      Shot(
        'assets/shots/aurix_2.webp',
        LocalizedString(
          en: 'Registration and login',
          ar: 'التسجيل والدخول',
          de: 'Registrierung und Login',
        ),
      ),
      Shot(
        'assets/shots/aurix_4.webp',
        LocalizedString(
          en: 'Admin dashboard',
          ar: 'لوحة الإدارة',
          de: 'Admin-Dashboard',
        ),
      ),
      Shot(
        'assets/shots/aurix_5.webp',
        LocalizedString(
          en: 'Evaluation system',
          ar: 'نظام التقييم',
          de: 'Bewertungssystem',
        ),
      ),
      Shot(
        'assets/shots/aurix_7.webp',
        LocalizedString(
          en: 'Components and typography',
          ar: 'المكونات والخطوط',
          de: 'Komponenten und Typografie',
        ),
      ),
      Shot(
        'assets/shots/aurix_8.webp',
        LocalizedString(
          en: 'Project summary',
          ar: 'ملخص المشروع',
          de: 'Projektübersicht',
        ),
      ),
      Shot(
        'assets/shots/aurix_9.webp',
        LocalizedString(en: 'By the numbers', ar: 'بالأرقام', de: 'In Zahlen'),
      ),
      Shot(
        'assets/shots/aurix_6.webp',
        LocalizedString(
          en: 'Colour palette',
          ar: 'لوحة الألوان',
          de: 'Farbpalette',
        ),
      ),
    ],
    facts: [
      Fact('90+', LocalizedString(en: 'screens', ar: 'شاشة', de: 'Screens')),
      Fact(
        '90+',
        LocalizedString(en: 'components', ar: 'مكوّن', de: 'Komponenten'),
      ),
      Fact(
        '2',
        LocalizedString(
          en: 'decision methods, AHP and TOPSIS',
          ar: 'طريقتا قرار، AHP وTOPSIS',
          de: 'Entscheidungsverfahren, AHP und TOPSIS',
        ),
      ),
    ],
  ),
  'portfolio': ProjectWorld(
    ground: Color(0xFFDCE0F4),
    text: Color(0xFF16133A),
    accent: Color(0xFF3F39C0),
    onAccent: Color(0xFFFFFFFF),
    shots: [
      Shot(
        'assets/shots/portfolio_1.webp',
        LocalizedString(
          en: 'Opening scene',
          ar: 'المشهد الافتتاحي',
          de: 'Eröffnungsszene',
        ),
      ),
      Shot(
        'assets/shots/portfolio_2.webp',
        LocalizedString(
          en: 'Ink becomes a phone',
          ar: 'الحبر يصبح هاتفاً',
          de: 'Tinte wird zum Telefon',
        ),
      ),
      Shot(
        'assets/shots/portfolio_3.webp',
        LocalizedString(
          en: 'Decision engine',
          ar: 'محرك القرار',
          de: 'Entscheidungs-Engine',
        ),
      ),
      Shot(
        'assets/shots/portfolio_4.webp',
        LocalizedString(
          en: 'Arabic, dark mode',
          ar: 'العربية في الوضع الداكن',
          de: 'Arabisch, dunkler Modus',
        ),
      ),
    ],
    facts: [
      Fact(
        '5,200',
        LocalizedString(
          en: 'drops of ink in the opening scene',
          ar: 'قطرة حبر في المشهد الافتتاحي',
          de: 'Tintentropfen in der Eröffnungsszene',
        ),
      ),
      Fact(
        '3',
        LocalizedString(
          en: 'languages, with right-to-left Arabic',
          ar: 'لغات، مع دعم العربية من اليمين لليسار',
          de: 'Sprachen, inklusive Arabisch von rechts nach links',
        ),
      ),
    ],
  ),
  'nabdh': ProjectWorld(
    ground: Color(0xFFD6126F),
    text: Color(0xFFFFFFFF),
    accent: Color(0xFFFFFFFF),
    onAccent: Color(0xFFB00B59),
    shots: [
      Shot(
        'assets/shots/nabdh_1.webp',
        LocalizedString(en: 'Cover', ar: 'الغلاف', de: 'Titelbild'),
      ),
      Shot(
        'assets/shots/nabdh_3.webp',
        LocalizedString(
          en: 'Home and listings',
          ar: 'الرئيسية وعرض المنتجات',
          de: 'Startseite und Produktlisten',
        ),
      ),
      Shot(
        'assets/shots/nabdh_2.webp',
        LocalizedString(
          en: 'Sign-in screens',
          ar: 'شاشات الدخول والتسجيل',
          de: 'Anmeldung',
        ),
      ),
      Shot(
        'assets/shots/nabdh_5.webp',
        LocalizedString(
          en: 'Map and delivery',
          ar: 'الخريطة والتوصيل',
          de: 'Karte und Lieferung',
        ),
      ),
      Shot(
        'assets/shots/nabdh_4.webp',
        LocalizedString(
          en: 'Product detail',
          ar: 'تفاصيل المنتج',
          de: 'Produktdetails',
        ),
      ),
      Shot(
        'assets/shots/nabdh_6.webp',
        LocalizedString(
          en: 'Profile and settings',
          ar: 'الملف الشخصي والإعدادات',
          de: 'Profil und Einstellungen',
        ),
      ),
      Shot(
        'assets/shots/nabdh_7.webp',
        LocalizedString(
          en: 'Colour and type',
          ar: 'الألوان والخطوط',
          de: 'Farbe und Schrift',
        ),
      ),
      Shot(
        'assets/shots/nabdh_8.webp',
        LocalizedString(
          en: 'Project summary',
          ar: 'ملخص المشروع',
          de: 'Projektübersicht',
        ),
      ),
    ],
    facts: [
      Fact('50+', LocalizedString(en: 'screens', ar: 'شاشة', de: 'Screens')),
      Fact(
        'RTL',
        LocalizedString(
          en: 'designed Arabic first',
          ar: 'مصمم للعربية أولاً',
          de: 'zuerst für Arabisch gestaltet',
        ),
      ),
    ],
  ),
  'dashboard': ProjectWorld(
    ground: Color(0xFF45DCF2),
    text: Color(0xFF150B3D),
    accent: Color(0xFF4A22C9),
    onAccent: Color(0xFFFFFFFF),
    shots: [
      Shot(
        'assets/shots/aevum_3.webp',
        LocalizedString(
          en: 'Full dashboard',
          ar: 'اللوحة كاملة',
          de: 'Gesamtes Dashboard',
        ),
      ),
      Shot(
        'assets/shots/aevum_1.webp',
        LocalizedString(en: 'Cover', ar: 'الغلاف', de: 'Titelbild'),
      ),
      Shot(
        'assets/shots/aevum_6.webp',
        LocalizedString(
          en: 'Project summary',
          ar: 'ملخص المشروع',
          de: 'Projektübersicht',
        ),
      ),
      Shot(
        'assets/shots/aevum_5.webp',
        LocalizedString(
          en: 'Components and typography',
          ar: 'المكونات والخطوط',
          de: 'Komponenten und Typografie',
        ),
      ),
      Shot(
        'assets/shots/aevum_4.webp',
        LocalizedString(
          en: 'Colour system',
          ar: 'نظام الألوان',
          de: 'Farbsystem',
        ),
      ),
      Shot(
        'assets/shots/aevum_7.webp',
        LocalizedString(en: 'By the numbers', ar: 'بالأرقام', de: 'In Zahlen'),
      ),
    ],
    facts: [
      Fact(
        '8+',
        LocalizedString(
          en: 'widget types',
          ar: 'أنواع من عناصر العرض',
          de: 'Widget-Typen',
        ),
      ),
      Fact(
        '4',
        LocalizedString(
          en: 'AI providers tracked',
          ar: 'مزوّدي ذكاء اصطناعي تحت المراقبة',
          de: 'überwachte KI-Anbieter',
        ),
      ),
    ],
  ),
  'fodoora': ProjectWorld(
    ground: Color(0xFFFFD10F),
    text: Color(0xFF2A0C05),
    accent: Color(0xFFD91E12),
    onAccent: Color(0xFFFFFFFF),
    tall: true,
    shots: [
      Shot(
        'assets/shots/fodoora_1.webp',
        LocalizedString(
          en: 'Cover and pain points',
          ar: 'الغلاف ومشكلات المستخدم',
          de: 'Titelbild und Probleme',
        ),
      ),
      Shot(
        'assets/shots/fodoora_3.webp',
        LocalizedString(
          en: 'Final design',
          ar: 'التصميم النهائي',
          de: 'Finales Design',
        ),
      ),
      Shot(
        'assets/shots/fodoora_2.webp',
        LocalizedString(
          en: 'Research and decisions',
          ar: 'البحث وقرارات التصميم',
          de: 'Recherche und Entscheidungen',
        ),
      ),
      Shot(
        'assets/shots/fodoora_4.webp',
        LocalizedString(
          en: 'Colours, type and results',
          ar: 'الألوان والخطوط والنتائج',
          de: 'Farben, Schrift und Ergebnisse',
        ),
      ),
    ],
    facts: [
      Fact(
        '12',
        LocalizedString(
          en: 'user interviews',
          ar: 'مقابلة مع مستخدمين',
          de: 'Nutzerinterviews',
        ),
      ),
      Fact(
        '3',
        LocalizedString(
          en: 'design iterations',
          ar: 'جولات تصميم',
          de: 'Design-Iterationen',
        ),
      ),
    ],
  ),
};
