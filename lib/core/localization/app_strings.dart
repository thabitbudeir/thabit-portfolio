enum AppLanguage {
  en('EN', 'English'),
  ar('عربي', 'العربية'),
  de('DE', 'Deutsch');

  const AppLanguage(this.short, this.label);
  final String short;
  final String label;
}

class AppStrings {
  static AppLanguage _current = AppLanguage.en;
  static AppLanguage get currentLanguage => _current;
  static bool get isRTL => _current == AppLanguage.ar;
  static void setLanguage(AppLanguage lang) => _current = lang;

  static String get(String en, String ar, String de) => switch (_current) {
    AppLanguage.en => en,
    AppLanguage.ar => ar,
    AppLanguage.de => de,
  };

  // Navigation
  static String get navStart => get('Start', 'البداية', 'Start');
  static String get navWork => get('Work', 'الأعمال', 'Projekte');
  static String get navEngine => get('Try it', 'جرّبها', 'Ausprobieren');
  static String get navAbout => get('About', 'من أنا', 'Über mich');
  static String get navSkills => get('Skills', 'المهارات', 'Fähigkeiten');
  static String get navPath => get('Path', 'المسار', 'Werdegang');
  static String get navContact => get('Contact', 'تواصل', 'Kontakt');
  static String get menu => get('Menu', 'القائمة', 'Menü');
  static String get summary => get('Quick summary', 'ملخص سريع', 'Kurzprofil');
  static String get language => get('Language', 'اللغة', 'Sprache');
  static String get toDark => get('Dark mode', 'الوضع الداكن', 'Dunkler Modus');
  static String get toLight =>
      get('Light mode', 'الوضع الفاتح', 'Heller Modus');
  static String get close => get('Close', 'إغلاق', 'Schließen');
  static String get next => get('Next', 'التالي', 'Weiter');
  static String get previous => get('Previous', 'السابق', 'Zurück');

  // Command menu
  static String get searchHint => get(
    'Go to a section, open a project, change language…',
    'انتقل إلى قسم، افتح مشروعاً، غيّر اللغة…',
    'Abschnitt, Projekt oder Sprache suchen…',
  );
  static String get noResults => get(
    'Nothing matches. Try “contact” or “AURIX”.',
    'لا توجد نتائج. جرّب «تواصل» أو «أوريكس».',
    'Keine Treffer. Versuch „Kontakt“ oder „AURIX“.',
  );
  static String get copyEmail =>
      get('Copy email address', 'نسخ البريد الإلكتروني', 'E-Mail kopieren');
  static String get emailCopied =>
      get('Email address copied', 'تم نسخ البريد الإلكتروني', 'E-Mail kopiert');

  // Opening scene
  static String get heroTitle => get(
    'I design, build and ship digital products.',
    'أصمّم منتجات رقمية، وأبنيها، وأنشرها.',
    'Ich entwerfe, baue und veröffentliche digitale Produkte.',
  );
  static String get heroBody => get(
    'Thabit Budeir, Flutter developer and AI engineering student. I make mobile apps and intelligent systems that are useful first.',
    'ثابت بدير، مطوّر Flutter وطالب هندسة ذكاء اصطناعي. أبني تطبيقات جوال وأنظمة ذكية، والفائدة عندي قبل الإبهار.',
    'Thabit Budeir, Flutter-Entwickler und KI-Student. Ich baue Mobile-Apps und intelligente Systeme, die zuerst nützlich sind.',
  );
  static String get seeWork =>
      get('See the work', 'شاهد الأعمال', 'Projekte ansehen');
  static String get openCv =>
      get('Open my CV', 'افتح سيرتي الذاتية', 'Lebenslauf öffnen');

  static String get drawTitle =>
      get('First I draw it.', 'أرسمها أولاً.', 'Zuerst zeichne ich es.');
  static String get drawBody => get(
    'Research, wireframes and a design system come before code. AURIX alone took more than 90 screens and 90 components.',
    'البحث والنماذج الأولية ونظام التصميم تسبق الكود. أوريكس وحده احتاج أكثر من 90 شاشة و90 مكوّناً.',
    'Recherche, Wireframes und ein Designsystem kommen vor dem Code. Allein AURIX umfasst über 90 Screens und 90 Komponenten.',
  );
  static String get buildTitle =>
      get('Then I build it.', 'ثم أبنيها.', 'Dann baue ich es.');
  static String get buildBody => get(
    'One Flutter codebase for iOS, Android and the web, with Laravel, Firebase and PostgreSQL behind it.',
    'كود Flutter واحد لأجهزة iOS وAndroid والويب، وخلفه Laravel وFirebase وPostgreSQL.',
    'Eine Flutter-Codebasis für iOS, Android und das Web, dahinter Laravel, Firebase und PostgreSQL.',
  );
  static String get thinkTitle => get(
    'Then I teach it to decide.',
    'ثم أعلّمها كيف تقرّر.',
    'Dann lernt es zu entscheiden.',
  );
  static String get thinkBody => get(
    'OCR and language models read the documents. Decision algorithms weigh the options and show their reasoning.',
    'تقنيات OCR ومعالجة اللغة تقرأ المستندات، وخوارزميات القرار توازن الخيارات وتبيّن سبب الاختيار.',
    'OCR und Sprachverarbeitung lesen die Dokumente. Entscheidungsalgorithmen wägen ab und begründen das Ergebnis.',
  );
  static String get workTitle => get(
    'Nine projects, nine different worlds.',
    'تسعة مشاريع، ولكلّ منها عالمه.',
    'Neun Projekte, neun eigene Welten.',
  );

  // Work
  static String get readCase =>
      get('Read the case study', 'اقرأ دراسة الحالة', 'Fallstudie lesen');
  static String get code => 'GitHub';
  static String get live => get('Live site', 'الموقع المباشر', 'Live-Seite');

  // Decision engine
  static String get engineTitle => get(
    'You decide what matters. It finds the winner.',
    'أنت تحدد الأولويات، وهو يجد الفائز.',
    'Du setzt die Prioritäten. Es findet den Sieger.',
  );
  static String get engineBody => get(
    'This is TOPSIS, the ranking method inside AURIX, running live in your browser. Move the weights and watch five sample bids change places.',
    'هذه TOPSIS، طريقة الترتيب داخل أوريكس، تعمل الآن في متصفحك. حرّك الأوزان وشاهد خمسة عروض تجريبية تتبادل المراكز.',
    'Das ist TOPSIS, das Ranking-Verfahren in AURIX, live in deinem Browser. Verschiebe die Gewichte und sieh, wie fünf Beispielangebote die Plätze tauschen.',
  );
  static String get critPrice =>
      get('Low price', 'السعر الأقل', 'Niedriger Preis');
  static String get critDays =>
      get('Fast delivery', 'سرعة التسليم', 'Schnelle Lieferung');
  static String get critQuality =>
      get('Technical quality', 'الجودة الفنية', 'Technische Qualität');
  static String get critExperience =>
      get('Track record', 'الخبرة السابقة', 'Erfahrung');
  static String get presetBalanced => get('Balanced', 'متوازن', 'Ausgewogen');
  static String get presetCheap =>
      get('Tight budget', 'ميزانية محدودة', 'Kleines Budget');
  static String get presetFast => get('Urgent', 'مشروع عاجل', 'Dringend');
  static String get presetQuality =>
      get('Quality first', 'الجودة أولاً', 'Qualität zuerst');
  static String bidLine(int price, int days, int quality, int projects) => get(
    '\$${price}k, $days days, quality $quality/100, $projects past projects',
    '$price ألف دولار، $days يوماً، جودة $quality من 100، $projects مشروعاً سابقاً',
    '$price Tsd. \$, $days Tage, Qualität $quality/100, $projects Projekte',
  );
  static String get engineNote => get(
    'The score is how close a bid comes to the best value in every criterion, from 0 to 100. Sample data.',
    'النتيجة هي مدى اقتراب العرض من أفضل قيمة في كل معيار، من 0 إلى 100. البيانات تجريبية.',
    'Der Wert zeigt, wie nah ein Angebot am Bestwert jedes Kriteriums liegt, von 0 bis 100. Beispieldaten.',
  );

  // About
  static String get aboutStatement => get(
    'I study informatics engineering, specialising in artificial intelligence, and I build with Flutter. I like the moment when a tangled set of requirements turns into something clear that a person can simply use. I have led projects from the first plan to delivery, and I am still learning on every one of them.',
    'أدرس هندسة المعلوماتية باختصاص الذكاء الاصطناعي، وأبني باستخدام Flutter. أحب اللحظة التي تتحول فيها متطلبات متشابكة إلى شيء واضح يستخدمه الناس ببساطة. قدت مشاريع من الخطة الأولى حتى التسليم، وما زلت أتعلم من كل واحد منها.',
    'Ich studiere Informatik mit Schwerpunkt Künstliche Intelligenz und entwickle mit Flutter. Ich mag den Moment, in dem aus verworrenen Anforderungen etwas Klares wird, das man einfach benutzen kann. Ich habe Projekte vom ersten Plan bis zur Übergabe geleitet und lerne bei jedem dazu.',
  );
  static String get nowBuilding => get('Building', 'أبني', 'Ich baue');
  static String get nowBuildingV => get(
    'AURIX v1.0, now in development',
    'أوريكس v1.0، قيد التطوير الآن',
    'AURIX v1.0, derzeit in Entwicklung',
  );
  static String get nowLearning => get('Learning', 'أتعلّم', 'Ich lerne');
  static String get nowLearningV => get(
    'Advanced Flutter architecture, and English at B2',
    'معمارية Flutter المتقدمة، والإنكليزية مستوى B2',
    'Fortgeschrittene Flutter-Architektur und Englisch auf B2',
  );
  static String get nowExploring => get('Exploring', 'أستكشف', 'Ich erforsche');
  static String get nowExploringV => get(
    'AI inside mobile systems',
    'الذكاء الاصطناعي داخل أنظمة الجوال',
    'KI in mobilen Systemen',
  );
  static String get nowOpen => get('Open to', 'متاح لـ', 'Offen für');
  static String get nowOpenV => get(
    'Flutter and mobile work, remote from Syria',
    'فرص Flutter وتطوير الجوال، عن بُعد من سوريا',
    'Flutter- und Mobile-Aufträge, remote aus Syrien',
  );

  // Skills
  static String get skillsTitle => get(
    'The tools, and where I used them.',
    'أدواتي، وأين استخدمتها.',
    'Meine Werkzeuge und wo ich sie einsetze.',
  );
  static String get skillsBody => get(
    'Pick a project to see what it was built with, or pick a tool to see where it was used.',
    'اختر مشروعاً لترى بماذا بُني، أو اختر أداة لترى أين استُخدمت.',
    'Wähle ein Projekt, um seine Werkzeuge zu sehen, oder ein Werkzeug, um seine Projekte zu sehen.',
  );
  static String get skillElsewhere => get(
    'Part of my toolkit, outside the projects shown here.',
    'ضمن أدواتي، خارج المشاريع المعروضة هنا.',
    'Teil meines Werkzeugkastens, außerhalb der hier gezeigten Projekte.',
  );

  // Path
  static String get now => get('Now', 'الآن', 'Jetzt');
  static String get untilNow => get('now', 'حتى الآن', 'heute');
  static String get pathTitle =>
      get('How I got here.', 'كيف وصلت إلى هنا.', 'Wie ich hierher kam.');
  static String get certTitle => get('Certificates', 'الشهادات', 'Zertifikate');
  static String get certHint => get(
    'Open any sheet to read the original.',
    'افتح أي ورقة لقراءة الشهادة الأصلية.',
    'Öffne ein Blatt, um das Original zu lesen.',
  );

  // Identity
  static String get identityTitle => get(
    'My logo began as my signature.',
    'شعاري بدأ من توقيعي.',
    'Mein Logo begann als Unterschrift.',
  );
  static String get identityBody => get(
    'Drag the handle to watch the ink become an engineered mark.',
    'اسحب المقبض لترى الحبر يتحول إلى رمز هندسي.',
    'Zieh den Regler und sieh, wie aus Tinte ein konstruiertes Zeichen wird.',
  );
  static String get identityInk => get('Ink', 'الحبر', 'Tinte');
  static String get identitySystem => get('System', 'النظام', 'System');
  static String get identityOpen => get(
    'See the full identity',
    'شاهد الهوية كاملة',
    'Ganze Identität ansehen',
  );
  static String get identityWhyTitle =>
      get('Why now', 'لماذا الآن', 'Warum jetzt');
  static String get identityWhyBody => get(
    'As my work grew into software architecture, Flutter and AI, I wanted an identity that does more than state my name. It should show how I work: engineering precision with a personal touch.',
    'مع توسّع عملي في معمارية البرمجيات وFlutter والذكاء الاصطناعي، أردت هوية لا تكتفي بذكر اسمي، بل تُظهر طريقتي في العمل: دقة هندسية بلمسة شخصية.',
    'Als meine Arbeit in Softwarearchitektur, Flutter und KI wuchs, wollte ich eine Identität, die mehr tut, als meinen Namen zu nennen. Sie soll zeigen, wie ich arbeite: technische Präzision mit persönlicher Note.',
  );
  static String get identityMarkTitle =>
      get('The monogram', 'المونوغرام', 'Das Monogramm');
  static String get identityMarkBody => get(
    'The bar of the T rises at the angle of the stroke that opens my signature. Under it, one stem serves both letters and two solid arcs complete the B. It stays readable at the size of a browser tab.',
    'عارضة حرف T ترتفع بزاوية الخط الذي يبدأ به توقيعي. وتحتها ساق واحدة تخدم الحرفين، وقوسان مصمتان يكملان حرف B. ويبقى الرمز مقروءاً حتى بحجم أيقونة المتصفح.',
    'Der Balken des T steigt im Winkel des Strichs, mit dem meine Unterschrift beginnt. Darunter trägt ein Stamm beide Buchstaben, zwei massive Bögen vollenden das B. Das Zeichen bleibt selbst im Browser-Tab lesbar.',
  );
  static String get identityColorTitle => get('Colour', 'الألوان', 'Farbe');
  static String get identityColorBody => get(
    'Charcoal for depth, off-white for clarity, silver for technology. On this site they meet the blue of the pen that wrote the signature.',
    'الفحمي للعمق، والأبيض المطفأ للوضوح، والفضي للتقنية. وفي هذا الموقع تلتقي مع زرقة القلم الذي كتب التوقيع.',
    'Anthrazit für Tiefe, Off-White für Klarheit, Silber für Technologie. Auf dieser Seite treffen sie auf das Blau des Stifts, der die Unterschrift schrieb.',
  );
  static String get colorCharcoal => get('Charcoal', 'فحمي', 'Anthrazit');
  static String get colorOffWhite => get('Off-white', 'أبيض مطفأ', 'Off-White');
  static String get colorSilver => get('Silver', 'فضي', 'Silber');
  static String get colorInk => get('Pen ink', 'حبر القلم', 'Stifttinte');
  static String get identityElements =>
      get('The three marks', 'الرموز الثلاثة', 'Die drei Zeichen');

  // Contact
  static String get contactTitle => get(
    "Let's build something useful.",
    'لنبنِ شيئاً مفيداً.',
    'Lass uns etwas Nützliches bauen.',
  );
  static String get contactBody => get(
    'Product engineering, AI-focused systems or interface design. Tell me what you need and I will answer by email.',
    'هندسة منتجات، أو أنظمة ذكاء اصطناعي، أو تصميم واجهات. أخبرني بما تحتاجه وسأرد عليك بالبريد.',
    'Produktentwicklung, KI-Systeme oder Interface-Design. Sag mir, was du brauchst, und ich antworte per E-Mail.',
  );
  static String get signHere => get(
    'Your turn. Sign here.',
    'دورك الآن. وقّع هنا.',
    'Du bist dran. Hier unterschreiben.',
  );
  static String get signed => get(
    'Signed. Now send the details.',
    'تم التوقيع. أرسل التفاصيل الآن.',
    'Unterschrieben. Jetzt die Details senden.',
  );
  static String get signStays => get(
    'Your signature stays in this browser tab.',
    'توقيعك يبقى في هذه الصفحة فقط.',
    'Deine Unterschrift bleibt in diesem Browser-Tab.',
  );
  static String get clear => get('Clear', 'مسح', 'Löschen');
  static String get writeMe =>
      get('Write me an email', 'اكتب لي رسالة', 'Schreib mir eine E-Mail');
  static String get email => get('Email', 'البريد', 'E-Mail');
  static String get phone => get('Phone', 'الهاتف', 'Telefon');
  static String get linkFailed => get(
    'Could not open the link. The address was copied instead.',
    'تعذّر فتح الرابط، فتم نسخ العنوان بدلاً من ذلك.',
    'Link konnte nicht geöffnet werden. Die Adresse wurde kopiert.',
  );
  static String get rights => get(
    'Designed and built by Thabit Budeir in Flutter.',
    'تصميم وتطوير ثابت بدير باستخدام Flutter.',
    'Entworfen und gebaut von Thabit Budeir mit Flutter.',
  );

  // Summary
  static String get sumRole => get(
    'Flutter developer and AI engineering student',
    'مطوّر Flutter وطالب هندسة ذكاء اصطناعي',
    'Flutter-Entwickler und KI-Student',
  );
  static String get sumStack => get('Core stack', 'التقنيات الأساسية', 'Stack');
  static String get sumStudy => get('Education', 'التعليم', 'Ausbildung');
  static String get sumNow => get('Now', 'حالياً', 'Aktuell');
  static String get sumFlagship =>
      get('Main project', 'المشروع الرئيسي', 'Hauptprojekt');
  static String get sumLanguages =>
      get('Site languages', 'لغات الموقع', 'Sprachen der Seite');

  // Case study
  static String get problem => get('The problem', 'المشكلة', 'Das Problem');
  static String get solution => get('The solution', 'الحل', 'Die Lösung');
  static String get role => get('My role', 'دوري', 'Meine Rolle');
  static String get builtWith =>
      get('Built with', 'بُني باستخدام', 'Gebaut mit');
  static String get features =>
      get('What it does', 'ماذا يقدّم', 'Was es kann');
  static String get architecture => get(
    'How it fits together',
    'كيف تترابط الأجزاء',
    'Wie alles zusammenhängt',
  );
  static String get aiPart => get(
    'Where the AI works',
    'أين يعمل الذكاء الاصطناعي',
    'Wo die KI arbeitet',
  );
  static String get security => get('Security', 'الأمان', 'Sicherheit');
  static String get performance => get('Performance', 'الأداء', 'Performance');
  static String get challenge =>
      get('The hard part', 'الجزء الأصعب', 'Das Schwierige');
  static String get learned =>
      get('What I learned', 'ماذا تعلّمت', 'Was ich gelernt habe');
  static String get screens => get('Screens', 'الشاشات', 'Screens');
  static String get demoData => get(
    'Every name and number on these screens is invented. No real records are shown.',
    'كل الأسماء والأرقام في هذه الشاشات وهمية، ولا تظهر فيها أي سجلات حقيقية.',
    'Alle Namen und Zahlen auf diesen Screens sind erfunden. Echte Daten werden nicht gezeigt.',
  );
  static String get nextProject =>
      get('Next project', 'المشروع التالي', 'Nächstes Projekt');
}
