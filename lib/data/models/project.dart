import '../../core/localization/localized_string.dart';

class Project {
  final String id;
  final LocalizedString name;
  final LocalizedString description;
  final LocalizedString longDescription;
  final String technologies;
  final LocalizedString role;
  final LocalizedString problem;
  final LocalizedString solution;
  final LocalizedString? architectureDesc;
  final LocalizedString keyFeatures;
  final LocalizedString challenges;
  final LocalizedString? learnings;
  final LocalizedString? security;
  final LocalizedString? performance;
  final LocalizedString? aiIntegration;
  final String? githubUrl;
  final String? demoUrl;

  Project({
    required this.id,
    required this.name,
    required this.description,
    required this.longDescription,
    required this.technologies,
    required this.role,
    required this.problem,
    required this.solution,
    this.architectureDesc,
    required this.keyFeatures,
    required this.challenges,
    this.learnings,
    this.security,
    this.performance,
    this.aiIntegration,
    this.githubUrl,
    this.demoUrl,
  });
}

class ProjectData {
  static final List<Project> projects = [
    Project(
      id: 'campaigns',
      name: const LocalizedString(
        en: 'Relief Campaigns',
        ar: 'منصة الحملات',
        de: 'Kampagnen',
      ),
      description: const LocalizedString(
        en: 'Registration and aid distribution for every camp and community in Syria',
        ar: 'تسجيل المستفيدين وتوزيع المساعدات لجميع مخيمات وتجمعات سوريا',
        de: 'Registrierung und Hilfsverteilung für alle Lager und Gemeinden in Syrien',
      ),
      longDescription: const LocalizedString(
        en: 'The system GAPAR uses to register Palestinian refugee families and run its aid campaigns. Ten staff registered about 80,000 people with it, and 5,000 beneficiaries have been served through its campaigns.',
        ar: 'النظام الذي تستخدمه الهيئة لتسجيل عائلات اللاجئين الفلسطينيين وإدارة حملات المساعدة. سجّل عشرة موظفين عبره نحو 80 ألف شخص، ووُزّعت المساعدات من خلاله على 5,000 مستفيد.',
        de: 'Das System, mit dem GAPAR palästinensische Flüchtlingsfamilien registriert und Hilfskampagnen steuert. Zehn Mitarbeitende haben damit rund 80.000 Menschen erfasst, 5.000 wurden über Kampagnen versorgt.',
      ),
      technologies: 'PHP · MySQL · Twig · Bootstrap RTL · PWA',
      role: const LocalizedString(
        en: 'Fully responsible: idea, design, build, launch, then fixes and changes',
        ar: 'مسؤول عنها بالكامل: من الفكرة والتصميم والبناء إلى الإطلاق ثم المعالجة والتعديل',
        de: 'Voll verantwortlich: Idee, Design, Umsetzung, Start, danach Korrekturen und Änderungen',
      ),
      problem: const LocalizedString(
        en: 'Families live across many camps and communities, and a small team has to register them all and know who has already received aid.',
        ar: 'العائلات موزّعة على مخيمات وتجمعات كثيرة، وعلى فريق صغير أن يسجّلها كلها ويعرف من استلم المساعدة ومن لم يستلمها.',
        de: 'Die Familien leben in vielen Lagern und Gemeinden. Ein kleines Team muss alle erfassen und wissen, wer schon Hilfe erhalten hat.',
      ),
      solution: const LocalizedString(
        en: 'One registry for people and families, open to a public registration portal and reviewed by staff. Campaigns pick their beneficiaries from it, and every handover is recorded.',
        ar: 'سجل واحد للأفراد والعائلات، تصله الطلبات من بوابة تسجيل عامة ويراجعها الموظفون. تختار الحملات مستفيديها منه، ويُسجَّل كل استلام.',
        de: 'Ein Register für Personen und Familien, gespeist aus einem öffentlichen Portal und vom Team geprüft. Kampagnen wählen daraus ihre Begünstigten, jede Übergabe wird festgehalten.',
      ),
      architectureDesc: const LocalizedString(
        en: 'Server-rendered PHP with Twig templates over MySQL. Each branch works in its own scope, and the central office sees them together.',
        ar: 'تطبيق PHP بقوالب Twig فوق قاعدة MySQL. يعمل كل فرع ضمن نطاقه، وترى الإدارة العامة الفروع مجتمعة.',
        de: 'Serverseitiges PHP mit Twig-Vorlagen auf MySQL. Jede Filiale arbeitet in ihrem Bereich, die Zentrale sieht alle zusammen.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Records for people and whole families\n• Campaigns with chosen beneficiaries and materials\n• Distribution batches and recorded handovers\n• Public registration portal with staff approval\n• Branches with their own scope\n• Field audit of records\n• Excel import and data export',
        ar: '• سجلات للأفراد والعائلات كاملة\n• حملات بمستفيدين ومواد محددة\n• دفعات توزيع وتسجيل للاستلام\n• بوابة تسجيل عامة بموافقة الموظفين\n• فروع لكل منها نطاقه\n• تدقيق ميداني للسجلات\n• استيراد من Excel وتصدير للبيانات',
        de: '• Datensätze für Personen und ganze Familien\n• Kampagnen mit gewählten Begünstigten und Gütern\n• Verteilungsrunden und erfasste Übergaben\n• Öffentliches Registrierungsportal mit Freigabe\n• Filialen mit eigenem Bereich\n• Prüfung der Daten vor Ort\n• Excel-Import und Datenexport',
      ),
      challenges: const LocalizedString(
        en: 'Ten people registering about 80,000 others: every form and search had to stay quick.',
        ar: 'عشرة موظفين يسجّلون نحو 80 ألف شخص، فكان لا بد أن تبقى كل استمارة وكل عملية بحث سريعة.',
        de: 'Zehn Menschen erfassen rund 80.000 andere: Jedes Formular und jede Suche musste schnell bleiben.',
      ),
    ),
    Project(
      id: 'athar',
      name: const LocalizedString(en: 'Athar', ar: 'أثر', de: 'Athar'),
      description: const LocalizedString(
        en: 'The authority\'s complete internal platform',
        ar: 'منصة الهيئة الداخلية الكاملة',
        de: 'Die vollständige interne Plattform der Behörde',
      ),
      longDescription: const LocalizedString(
        en: 'Athar means trace. It is GAPAR\'s complete internal platform: people, structure, leave, training, documents and warehouses in one place, with a record of every change.',
        ar: 'نظام ERP يجمع عمل الهيئة: الموظفون والهيكل التنظيمي والإجازات والتدريب والمستندات والمستودعات في مكان واحد، ولكل تغيير أثر محفوظ.',
        de: 'Athar bedeutet Spur. Die vollständige interne Plattform von GAPAR: Personal, Struktur, Urlaub, Schulung, Dokumente und Lager an einem Ort, und jede Änderung bleibt nachvollziehbar.',
      ),
      technologies: 'PHP · MySQL · JavaScript · PWA',
      role: const LocalizedString(
        en: 'Fully responsible: idea, design, build, launch, then fixes and changes',
        ar: 'مسؤول عنها بالكامل: من الفكرة والتصميم والبناء إلى الإطلاق ثم المعالجة والتعديل',
        de: 'Voll verantwortlich: Idee, Design, Umsetzung, Start, danach Korrekturen und Änderungen',
      ),
      problem: const LocalizedString(
        en: 'Staff files, leave, training and equipment each need their own records, and those records depend on one another.',
        ar: 'ملفات الموظفين والإجازات والتدريب والعهد يحتاج كل منها إلى سجلاته، وهذه السجلات مرتبطة ببعضها.',
        de: 'Personalakten, Urlaub, Schulungen und Ausstattung brauchen eigene Daten, die voneinander abhängen.',
      ),
      solution: const LocalizedString(
        en: 'A single system built around the employee file. Leave, courses, decisions and equipment all link back to it.',
        ar: 'نظام واحد محوره ملف الموظف، ترتبط به الإجازات والدورات والقرارات والعهد.',
        de: 'Ein System rund um die Personalakte. Urlaub, Kurse, Beschlüsse und Ausstattung sind mit ihr verknüpft.',
      ),
      architectureDesc: const LocalizedString(
        en: 'A PHP application with its own API over MySQL, and an interface that installs like an app.',
        ar: 'تطبيق PHP بواجهة برمجية خاصة فوق قاعدة MySQL، وواجهة يمكن تثبيتها كتطبيق.',
        de: 'Eine PHP-Anwendung mit eigener API auf MySQL und einer Oberfläche, die sich wie eine App installieren lässt.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Employee files and career history\n• Organisation structure\n• Leave, balances and absences\n• Training courses and certificates\n• Documents and decisions\n• Warehouses, stock and equipment in use\n• Reports, print and export',
        ar: '• ملفات الموظفين ومسارهم المهني\n• الهيكل التنظيمي\n• الإجازات والأرصدة والغياب\n• الدورات التدريبية والشهادات\n• المستندات والقرارات\n• المستودعات والمخزون والعهد\n• التقارير والطباعة والتصدير',
        de: '• Personalakten und Laufbahn\n• Organisationsstruktur\n• Urlaub, Salden und Abwesenheiten\n• Schulungen und Zertifikate\n• Dokumente und Beschlüsse\n• Lager, Bestand und ausgegebene Ausstattung\n• Berichte, Druck und Export',
      ),
      challenges: const LocalizedString(
        en: 'Thirteen sections had to feel like one system, with each person seeing only what concerns them.',
        ar: 'ثلاثة عشر قسماً يجب أن تبدو نظاماً واحداً، مع بقاء كل شخص ضمن ما يخصّه.',
        de: 'Dreizehn Bereiche sollten sich wie ein System anfühlen, und jede Person sieht nur, was sie betrifft.',
      ),
      security: const LocalizedString(
        en: 'Permissions are set by operation, field and scope, and every operation goes into an audit log.',
        ar: 'تُحدَّد الصلاحيات حسب العملية والحقل والنطاق، وتُحفظ كل عملية في سجل تدقيق.',
        de: 'Rechte gelten je Vorgang, Feld und Bereich, und jeder Vorgang landet im Prüfprotokoll.',
      ),
    ),
    Project(
      id: 'archive',
      name: const LocalizedString(
        en: 'The Archive',
        ar: 'الأرشيف',
        de: 'Das Archiv',
      ),
      description: const LocalizedString(
        en: 'Every official decision written, documented and easy to find',
        ar: 'كل قرار رسمي مكتوب وموثّق ويسهل الوصول إليه',
        de: 'Jeder amtliche Beschluss verfasst, dokumentiert und auffindbar',
      ),
      longDescription: const LocalizedString(
        en: 'GAPAR\'s workspace for decisions and official letters, from writing to print to archive. It holds 140 archived and documented decisions and serves more than 100 users.',
        ar: 'مساحة عمل الهيئة للقرارات والكتب الرسمية، من الكتابة إلى الطباعة إلى الأرشفة. تضم 140 قراراً مؤرشفاً وموثّقاً، ويستخدمها أكثر من 100 مستخدم.',
        de: 'Der Arbeitsplatz von GAPAR für Beschlüsse und amtliche Schreiben, vom Verfassen über den Druck bis zur Ablage. 140 Beschlüsse sind archiviert und dokumentiert, über 100 Personen nutzen ihn.',
      ),
      technologies: 'React · TypeScript · PHP · MySQL',
      role: const LocalizedString(
        en: 'Fully responsible: idea, design, build, launch, then fixes and changes',
        ar: 'مسؤول عنها بالكامل: من الفكرة والتصميم والبناء إلى الإطلاق ثم المعالجة والتعديل',
        de: 'Voll verantwortlich: Idee, Design, Umsetzung, Start, danach Korrekturen und Änderungen',
      ),
      problem: const LocalizedString(
        en: 'Official decisions have to look the same, carry the right signatures and still be easy to find long after they are issued.',
        ar: 'يجب أن تصدر القرارات الرسمية بشكل موحّد وبالتواقيع الصحيحة، وأن يبقى الوصول إليها سهلاً بعد صدورها بزمن.',
        de: 'Amtliche Beschlüsse müssen einheitlich aussehen, richtig unterzeichnet sein und auch lange danach auffindbar bleiben.',
      ),
      solution: const LocalizedString(
        en: 'Staff write inside the official template and see the printed page as they type. The document is then numbered, checked and filed in the same place.',
        ar: 'يكتب الموظف داخل القالب الرسمي ويرى الورقة المطبوعة أثناء الكتابة، ثم تُرقَّم الوثيقة وتُوثَّق وتُحفظ في المكان نفسه.',
        de: 'Geschrieben wird direkt in der amtlichen Vorlage mit Live-Ansicht der Druckseite. Danach wird das Dokument nummeriert, geprüft und am selben Ort abgelegt.',
      ),
      architectureDesc: const LocalizedString(
        en: 'A React and TypeScript interface over a PHP API and a MySQL database.',
        ar: 'واجهة React وTypeScript فوق واجهة برمجية PHP وقاعدة بيانات MySQL.',
        de: 'Eine Oberfläche in React und TypeScript auf einer PHP-API mit MySQL.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Official template with live page preview\n• Search by name, number, year and type\n• Incoming, outgoing and administrative documents\n• Signatures and print-ready pages\n• Branches with separate archives\n• Notifications and support requests',
        ar: '• قالب رسمي مع معاينة حية للصفحة\n• بحث بالاسم والرقم والسنة والنوع\n• وارد وصادر وأوامر إدارية\n• تواقيع وصفحات جاهزة للطباعة\n• فروع بأرشيفات مستقلة\n• إشعارات وطلبات دعم',
        de: '• Amtliche Vorlage mit Live-Vorschau\n• Suche nach Name, Nummer, Jahr und Art\n• Eingang, Ausgang und Verwaltungsanordnungen\n• Unterschriften und druckfertige Seiten\n• Filialen mit getrennten Archiven\n• Benachrichtigungen und Support-Anfragen',
      ),
      challenges: const LocalizedString(
        en: 'What appears on screen had to match the printed official page.',
        ar: 'كان يجب أن يطابق ما يظهر على الشاشة الورقةَ الرسمية المطبوعة.',
        de: 'Die Bildschirmansicht musste der gedruckten amtlichen Seite entsprechen.',
      ),
      security: const LocalizedString(
        en: 'Access follows the person\'s role and the document itself, and an audit log keeps every action.',
        ar: 'يعتمد الوصول على دور المستخدم وعلى الوثيقة نفسها، ويحفظ سجل التدقيق كل إجراء.',
        de: 'Der Zugriff richtet sich nach Rolle und Dokument, ein Prüfprotokoll hält jede Aktion fest.',
      ),
    ),
    Project(
      id: 'proposals',
      name: const LocalizedString(
        en: 'Proposals Portal',
        ar: 'بوابة المقترحات',
        de: 'Projektportal',
      ),
      description: const LocalizedString(
        en: 'The authority\'s official platform for projects',
        ar: 'المنصة المعتمدة للمشاريع في الهيئة',
        de: 'Die offizielle Projektplattform der Behörde',
      ),
      longDescription: const LocalizedString(
        en: 'Anyone can propose a development project, and GAPAR reviews it, approves it and shows what was completed. It is the platform the authority has adopted for its projects.',
        ar: 'يقدّم أي شخص مقترح مشروع تنموي، فتراجعه الهيئة وتعتمده وتعرض ما أُنجز منه. وهي المنصة المعتمدة للمشاريع في الهيئة.',
        de: 'Alle können ein Entwicklungsprojekt vorschlagen. GAPAR prüft es, gibt es frei und zeigt, was fertig wurde. Die Behörde nutzt das Portal offiziell für ihre Projekte.',
      ),
      technologies: 'PHP · MySQL · Bootstrap RTL',
      role: const LocalizedString(
        en: 'Fully responsible: idea, design, build, launch, then fixes and changes',
        ar: 'مسؤول عنها بالكامل: من الفكرة والتصميم والبناء إلى الإطلاق ثم المعالجة والتعديل',
        de: 'Voll verantwortlich: Idee, Design, Umsetzung, Start, danach Korrekturen und Änderungen',
      ),
      problem: const LocalizedString(
        en: 'Project ideas and requests to hold activities need one clear way in, and applicants need to know what happened to them.',
        ar: 'تحتاج أفكار المشاريع وطلبات الأنشطة إلى مدخل واحد واضح، ويحتاج أصحابها إلى معرفة مصيرها.',
        de: 'Projektideen und Anträge für Aktivitäten brauchen einen klaren Eingang, und Antragstellende wollen den Stand kennen.',
      ),
      solution: const LocalizedString(
        en: 'A public directory of approved projects with a submission form, and a review dashboard behind it. Activity requests have their own page with a follow-up number.',
        ar: 'دليل عام للمشاريع المعتمدة مع استمارة تقديم، وخلفه لوحة مراجعة. ولطلبات الأنشطة صفحة مستقلة برقم متابعة.',
        de: 'Ein öffentliches Verzeichnis freigegebener Projekte mit Antragsformular, dahinter ein Prüf-Dashboard. Aktivitäten haben eine eigene Seite mit Vorgangsnummer.',
      ),
      architectureDesc: const LocalizedString(
        en: 'A PHP application over MySQL. The form is built from fields the staff can edit, so it changes without new code.',
        ar: 'تطبيق PHP فوق MySQL. تُبنى الاستمارة من حقول يعدّلها الموظفون، فتتغير دون كود جديد.',
        de: 'Eine PHP-Anwendung auf MySQL. Das Formular besteht aus Feldern, die das Team selbst ändert, ohne neuen Code.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Public project directory with filters\n• Submission form the staff can edit\n• Review, approval and completion\n• Activity requests with follow-up\n• Partners and completed projects\n• Arabic, English and Turkish content',
        ar: '• دليل عام للمشاريع مع تصفية\n• استمارة تقديم يعدّلها الموظفون\n• مراجعة واعتماد وإنجاز\n• طلبات أنشطة مع متابعة\n• شركاء ومشاريع منجزة\n• محتوى بالعربية والإنكليزية والتركية',
        de: '• Öffentliches Projektverzeichnis mit Filtern\n• Vom Team anpassbares Formular\n• Prüfung, Freigabe und Abschluss\n• Aktivitätsanträge mit Nachverfolgung\n• Partner und abgeschlossene Projekte\n• Inhalte auf Arabisch, Englisch und Türkisch',
      ),
      challenges: const LocalizedString(
        en: 'Submissions arrive in one language and are read in three, so translations can be reviewed by a person before they are used.',
        ar: 'تصل المقترحات بلغة وتُقرأ بثلاث، لذلك يمكن مراجعة الترجمات بشرياً قبل اعتمادها.',
        de: 'Anträge kommen in einer Sprache und werden in dreien gelesen, daher kann ein Mensch die Übersetzungen vorher prüfen.',
      ),
    ),
    Project(
      id: 'aurix',
      name: const LocalizedString(en: 'AURIX', ar: 'أوريكس'),
      description: const LocalizedString(
        en: 'Smart Tender Management System',
        ar: 'نظام ذكي لإدارة المناقصات',
      ),
      longDescription: const LocalizedString(
        en: 'A comprehensive tender management system that streamlines the procurement process for organizations. The platform enables efficient creation, submission, and evaluation of tenders with intelligent features.',
        ar: 'نظام شامل لإدارة المناقصات يعمل على تبسيط عملية الشراء في المؤسسات، ويتيح إنشاء وتقديم وتقييم المناقصات بكفاءة عالية وبميزات ذكية.',
      ),
      technologies:
          'Flutter · Laravel · PostgreSQL · AI · MCDM · GetX · Firebase',
      role: const LocalizedString(
        en: 'Lead Flutter Developer & UI Architect',
        ar: 'مطور فلاتر رئيسي ومهندس واجهات المستخدم',
      ),
      problem: const LocalizedString(
        en: 'Organizations faced challenges in managing tenders efficiently, with manual processes leading to delays, errors, and lack of transparency in decision-making.',
        ar: 'واجهت المؤسسات تحديات في إدارة المناقصات بكفاءة، حيث تؤدي العمليات اليدوية إلى تأخير وأخطاء وعدم شفافية في اتخاذ القرار.',
      ),
      solution: const LocalizedString(
        en: 'Built a cross-platform Flutter application integrated with a Laravel backend. The solution implements a multi-role ecosystem where tenders are analyzed and matched using AI and MCDM algorithms.',
        ar: 'تم بناء تطبيق فلاتر متعدد المنصات متكامل مع خادم Laravel، ويعتمد النظام على بيئة متعددة الأدوار حيث تُحلَّل المناقصات وتُطابَق باستخدام خوارزميات الذكاء الاصطناعي وMCDM.',
      ),
      architectureDesc: const LocalizedString(
        en: 'Clean architecture with layered services: presentation (Flutter/GetX), domain, and data (Laravel API + PostgreSQL). AI evaluation module consumed via REST endpoints.',
        ar: 'معمارية نظيفة بطبقات منفصلة: طبقة العرض (Flutter/GetX)، وطبقة المجال، وطبقة البيانات (Laravel API + PostgreSQL)، مع وحدة تقييم بالذكاء الاصطناعي تُستهلك عبر REST.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Smart document upload and parsing\n• AI-based tender matching\n• Multi-Criteria Decision Making (MCDM) evaluation\n• Real-time notifications\n• Multi-role access control\n• Comprehensive reporting dashboard',
        ar: '• رفع وتحليل ذكي للمستندات\n• مطابقة المناقصات بالذكاء الاصطناعي\n• تقييم متعدد المعايير (MCDM)\n• إشعارات فورية\n• تحكم بالصلاحيات متعدد الأدوار\n• لوحة تقارير شاملة',
      ),
      challenges: const LocalizedString(
        en: 'Implementing real-time synchronization across devices and building a responsive RTL UI.',
        ar: 'تنفيذ مزامنة فورية بين الأجهزة وبناء واجهة متجاوبة تدعم اللغة العربية RTL.',
      ),
      learnings: const LocalizedString(
        en: 'Gained deep experience in state management with GetX and AI-assisted decision-making.',
        ar: 'اكتسبت خبرة عميقة في إدارة الحالة باستخدام GetX واتخاذ القرار المدعوم بالذكاء الاصطناعي.',
      ),
      security: const LocalizedString(
        en: 'Role-based access control with token authentication and encrypted document storage.',
        ar: 'تحكم بالوصول قائم على الأدوار مع مصادقة بالرموز وتخزين مشفر للمستندات.',
      ),
      performance: const LocalizedString(
        en: 'Optimized queries with PostgreSQL indexing and lazy-loaded lists for large tender datasets.',
        ar: 'استعلامات محسّنة بفهارس PostgreSQL وقوائم تحميل كسول لمجموعات المناقصات الكبيرة.',
      ),
      aiIntegration: const LocalizedString(
        en: 'MCDM engine ranks tenders by weighted criteria; OCR + NLP parse uploaded documents into structured data.',
        ar: 'محرك MCDM يرتب المناقصات حسب معايير موزونة؛ وتقنية OCR وNLP تحوّل المستندات المرفوعة إلى بيانات منظمة.',
      ),
    ),
    Project(
      id: 'nabdh',
      name: const LocalizedString(en: 'NABDH', ar: 'نبض'),
      description: const LocalizedString(
        en: 'Modern Shopping & E-commerce App',
        ar: 'تطبيق تسوق وتجارة إلكترونية حديث',
      ),
      longDescription: const LocalizedString(
        en: 'Nabdh is a complete shopping application designed for a smooth and enjoyable e-commerce experience. The app covers the full shopping journey — browsing products, viewing details, cart management, and a clean checkout flow — with a user-friendly UI.',
        ar: 'نبض تطبيق تسوق متكامل مصمم لتجربة تجارة إلكترونية سلسة وممتعة. يغطي التطبيق رحلة التسوق الكاملة — تصفح المنتجات، عرض التفاصيل، إدارة السلة، وتدفق إتمام الطلب — بواجهة سهلة الاستخدام.',
      ),
      technologies: 'Flutter · Dart · Firebase · REST APIs · UI/UX',
      role: const LocalizedString(
        en: 'Mobile App Developer & Designer',
        ar: 'مطور تطبيق جوال ومصمم',
      ),
      problem: const LocalizedString(
        en: 'Shopping apps often suffer from complicated flows, slow product browsing, and unclear checkout steps.',
        ar: 'غالباً ما تعاني تطبيقات التسوق من تدفقات معقدة وتصفح بطيء للمنتجات وخطوات إتمام طلب غير واضحة.',
      ),
      solution: const LocalizedString(
        en: 'Built a clean, visually appealing shopping app focused on fast browsing, clear product details, and an effortless cart-to-checkout experience.',
        ar: 'تم بناء تطبيق تسوق نظيف وجذاب بصرياً يركّز على التصفح السريع ووضوح تفاصيل المنتج وتجربة سهلة من السلة حتى إتمام الطلب.',
      ),
      architectureDesc: const LocalizedString(
        en: 'Feature-based structure with reusable product components, state management for the cart, and REST API integration for product data.',
        ar: 'بنية قائمة على الميزات مع مكونات منتجات قابلة لإعادة الاستخدام، وإدارة حالة للسلة، وربط بواجهات REST API لبيانات المنتجات.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Product catalog with search & categories\n• Product details screen\n• Shopping cart management\n• Checkout flow\n• RTL-friendly interface',
        ar: '• كتالوج منتجات مع بحث وتصنيفات\n• شاشة تفاصيل المنتج\n• إدارة سلة التسوق\n• تدفق إتمام الطلب\n• واجهة تدعم العربية RTL',
      ),
      challenges: const LocalizedString(
        en: 'Creating an intuitive and consistent shopping flow for a wide range of users.',
        ar: 'إنشاء تدفق تسوق بديهي ومتسق يناسب شريحة واسعة من المستخدمين.',
      ),
      learnings: const LocalizedString(
        en: 'Mastered the balance between rich product data and a simple, focused UI.',
        ar: 'أتقنت الموازنة بين بيانات المنتج الغنية وواجهة بسيطة ومركّزة.',
      ),
      githubUrl: 'https://github.com/thabitbudeir',
    ),
    Project(
      id: 'dashboard',
      name: const LocalizedString(en: 'AEVUM AI', ar: 'AEVUM AI'),
      description: const LocalizedString(
        en: 'Dashboard for monitoring AI systems',
        ar: 'لوحة تحكم لمراقبة أنظمة الذكاء الاصطناعي',
      ),
      longDescription: const LocalizedString(
        en: 'A professional management dashboard designed for enterprise resource planning and real-time data monitoring.',
        ar: 'لوحة تحكم إدارية احترافية مصممة لتخطيط موارد المؤسسات ومراقبة البيانات لحظياً.',
      ),
      technologies: 'Flutter Web · Dashboard UI · Charts · Data Analytics',
      role: const LocalizedString(
        en: 'Frontend Architect',
        ar: 'مهندس الواجهات الأمامية',
      ),
      problem: const LocalizedString(
        en: 'Complex data management without clear visualization tools.',
        ar: 'إدارة بيانات معقدة دون أدوات تصور واضحة.',
      ),
      solution: const LocalizedString(
        en: 'Designed and implemented a responsive web dashboard with interactive charts and metrics.',
        ar: 'تم تصميم وتنفيذ لوحة تحكم ويب متجاوبة مع رسوم بيانية تفاعلية ومؤشرات أداء.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Real-time analytics\n• Interactive data charts\n• Resource management\n• User activity tracking',
        ar: '• تحليلات لحظية\n• رسوم بيانية تفاعلية\n• إدارة الموارد\n• تتبع نشاط المستخدمين',
      ),
      challenges: const LocalizedString(
        en: 'Optimizing performance for high-frequency data updates.',
        ar: 'تحسين الأداء لتحديثات البيانات عالية التكرار.',
      ),
      learnings: const LocalizedString(
        en: 'Advanced techniques in Flutter Web optimization.',
        ar: 'تقنيات متقدمة في تحسين أداء Flutter Web.',
      ),
    ),
    Project(
      id: 'fodoora',
      name: const LocalizedString(en: 'Fodoora', ar: 'فدورة'),
      description: const LocalizedString(
        en: 'Premium Food Delivery Concept',
        ar: 'مفهوم توصيل طعام متميز',
      ),
      longDescription: const LocalizedString(
        en: 'A complete UX case study for a modern food delivery application focusing on user journey and visual identity.',
        ar: 'دراسة حالة UX كاملة لتطبيق توصيل طعام حديث تركز على رحلة المستخدم والهوية البصرية.',
      ),
      technologies: 'UX Design · Figma · Product Discovery',
      role: const LocalizedString(
        en: 'UX/UI Designer',
        ar: 'مصمم تجربة وواجهة المستخدم',
      ),
      problem: const LocalizedString(
        en: 'High friction in standard food ordering flows.',
        ar: 'احتكاك عالٍ في تدفقات طلب الطعام التقليدية.',
      ),
      solution: const LocalizedString(
        en: 'Redesigned the entire ordering experience to focus on speed and visual appeal.',
        ar: 'أعدت تصميم تجربة الطلب بالكامل للتركيز على السرعة والجاذبية البصرية.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Optimized checkout flow\n• Visual restaurant discovery\n• Real-time order tracking UI',
        ar: '• تدفق إتمام طلب محسّن\n• اكتشاف بصري للمطاعم\n• واجهة تتبع الطلب لحظياً',
      ),
      challenges: const LocalizedString(
        en: 'Maintaining brand consistency across multiple flows.',
        ar: 'الحفاظ على اتساق الهوية عبر تدفقات متعددة.',
      ),
      learnings: const LocalizedString(
        en: 'Deep dive into user psychology during ordering processes.',
        ar: 'دراسة متعمقة لعلم نفس المستخدم أثناء عمليات الطلب.',
      ),
    ),
    Project(
      id: 'portfolio',
      name: const LocalizedString(en: 'This site', ar: 'هذا الموقع'),
      description: const LocalizedString(
        en: 'The site you are looking at',
        ar: 'الموقع الذي تتصفحه الآن',
      ),
      longDescription: const LocalizedString(
        en: 'This website is a fully responsive Flutter Web application built from scratch. It presents my selected projects, UI/UX designs, certificates, skills, experience, and contact details in a visual language drawn from my own signature, with full EN/AR/DE localization and dark/light themes.',
        ar: 'هذا الموقع تطبيق Flutter Web متجاوب بالكامل مبني من الصفر، يعرض مشاريعي المختارة وتصاميم UI/UX وشهاداتي ومهاراتي وخبرتي وبيانات التواصل بلغة بصرية مستمدة من توقيعي، مع ترجمة كاملة EN/AR/DE ووضعين داكن وفاتح.',
      ),
      technologies: 'Flutter · Dart · GitHub Pages',
      role: const LocalizedString(
        en: 'Flutter Web Developer & Designer',
        ar: 'مطور ويب فلاتر ومصمم',
      ),
      problem: const LocalizedString(
        en: 'A static PDF resume is not enough to present the depth of real work, visual identity, and technical personality.',
        ar: 'السيرة الذاتية الورقية البسيطة لا تكفي لعرض عمق الأعمال الحقيقية والهوية البصرية والشخصية التقنية.',
      ),
      solution: const LocalizedString(
        en: 'Designed and built a fast, responsive Flutter Web portfolio with localized content (EN/AR/DE), interactive project case studies, and a cohesive technical visual system.',
        ar: 'صممت وبنيت بورتفوليو Flutter Web سريع ومتجاوب مع محتوى مترجم (EN/AR/DE)، ودراسات حالة تفاعلية للمشاريع، ونظام بصري تقني متماسك.',
      ),
      architectureDesc: const LocalizedString(
        en: 'Single-page component-based architecture: section widgets, centralized data models, localized strings, and reusable design-system primitives.',
        ar: 'معمارية صفحة واحدة قائمة على المكونات: ويدجت لكل قسم، ونماذج بيانات مركزية، ونصوص مترجمة، ومكونات نظام تصميم قابلة لإعادة الاستخدام.',
      ),
      keyFeatures: const LocalizedString(
        en: '• Full EN/AR/DE localization with RTL support\n• Dark & light themes\n• Interactive project case studies\n• Ink particle engine and a custom fragment shader\n• Live TOPSIS decision engine\n• Responsive across desktop, tablet, and mobile\n• GitHub Pages deployment',
        ar: '• ترجمة كاملة EN/AR/DE مع دعم RTL\n• وضع داكن ووضع فاتح\n• دراسات حالة تفاعلية للمشاريع\n• محرك جزيئات حبر وشيدر مخصص\n• محرك قرار TOPSIS حي\n• متجاوب مع سطح المكتب والحاسوب اللوحي والجوال\n• نشر على GitHub Pages',
      ),
      challenges: const LocalizedString(
        en: 'Handling RTL layout for all sections while preserving a consistent technical visual identity on every screen size.',
        ar: 'التعامل مع تخطيط RTL لجميع الأقسام مع الحفاظ على هوية بصرية تقنية متسقة على كل مقاسات الشاشات.',
      ),
      learnings: const LocalizedString(
        en: 'Deepened my skills in Flutter Web, responsive layouts, localization architecture, and automated deployment to GitHub Pages.',
        ar: 'طوّرت مهاراتي في Flutter Web والتخطيط المتجاوب ومعمارية الترجمة والنشر الآلي على GitHub Pages.',
      ),
      githubUrl: 'https://github.com/thabitbudeir',
      demoUrl: 'https://thabitbudeir.github.io/thabit-portfolio/',
    ),
  ];
}
