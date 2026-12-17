/// All user-facing Arabic strings live here.
/// Screens must use these constants — never hardcode text in a widget.
/// The app is Arabic-only; there is no localisation file in M0.
abstract final class AppStrings {
  static const String appName = 'وردي';
  static const String appTagline = 'وردك اليومي من القرآن الكريم';

  // Onboarding
  static const String onboardingSkip = 'تخطي';
  static const String onboardingNext = 'التالي';
  static const String onboardingStart = 'ابدأ';

  // Home
  static const String prayerTimes = 'مواقيت الصلاة';
  static const String nextPrayer = 'الصلاة القادمة';
  static const String currentWird = 'الورد الحالي';
  static const String continueReading = 'تابع قراءة الورد';
  static const String finishedReading = 'أتممت القراءة';
  static const String lastPosition = 'آخر موضع محفوظ تلقائيًا';
  static const String remainingPrefix = 'متبقي عليها';
  static const String prayerTimesSourceLocal =
      'محسوبة على جهازك — الطريقة المصرية';
  static const String prayerTimesSourceRemote =
      'من خدمة Aladhan — تحقق عند الاتصال';
  static const String viewAllPrayerTimes = 'عرض كل المواقيت';
  static const String signInToSync = 'سجّل دخولك لحفظ تقدمك ومزامنته';

  // Auth
  static const String signInTitle = 'تسجيل الدخول';
  static const String signUpTitle = 'إنشاء حساب';
  static const String nameLabel = 'الاسم *';
  static const String nameHint = 'اسمك';
  static const String emailLabel = 'البريد الإلكتروني *';
  static const String emailHint = 'example@mail.com';
  static const String passwordLabel = 'كلمة المرور *';
  static const String passwordHint = '6 أحرف على الأقل';
  static const String requiredFieldMark = '* حقول إجبارية';
  static const String photoOptional = 'الصورة اختيارية';
  static const String chooseAvatar = 'اختر صورة رمزية';
  static const String uploadPhoto = 'ارفع صورة من جهازك';
  static const String changePhoto = 'تغيير الصورة';
  static const String continueWithGoogle = 'المتابعة مع Google';
  static const String continueWithApple = 'المتابعة مع Apple';
  static const String orDivider = 'أو';
  static const String noAccountYet = 'ليس لديك حساب؟';
  static const String createAccountLink = 'أنشئ حسابًا';
  static const String haveAccount = 'لديك حساب بالفعل؟';
  static const String signInLink = 'سجّل دخولك';
  static const String demoModeBanner =
      'الوضع التجريبي: لا يوجد مشروع Supabase بعد، فالحساب يُحفظ على جهازك فقط ولا يُزامَن.';
  static const String demoUserNote = 'حساب تجريبي على هذا الجهاز';
  static const String authErrorNameRequired = 'من فضلك اكتب اسمك.';
  static const String authErrorEmailRequired = 'من فضلك اكتب بريدك الإلكتروني.';
  static const String authErrorEmailInvalid =
      'صيغة البريد الإلكتروني غير صحيحة.';
  static const String authErrorPasswordRequired = 'من فضلك اكتب كلمة المرور.';
  static const String authErrorPasswordShort =
      'كلمة المرور قصيرة — 6 أحرف على الأقل.';
  static const String authErrorSignInFailed =
      'تعذر تسجيل الدخول — تحقق من البريد وكلمة المرور.';
  static const String authErrorSignUpFailed =
      'تعذر إنشاء الحساب — حاول مرة أخرى.';
  static const String authErrorSocialFailed =
      'تعذر المتابعة بهذا الحساب — حاول مرة أخرى.';
  static const String signOut = 'تسجيل الخروج';
  static const String signOutDone = 'تم تسجيل الخروج.';
  static const String guestUser = 'ضيف';

  // Prayer
  static const String prayerFajr = 'الفجر';
  static const String prayerSunrise = 'الشروق';
  static const String prayerDhuhr = 'الظهر';
  static const String prayerAsr = 'العصر';
  static const String prayerMaghrib = 'المغرب';
  static const String prayerIsha = 'العشاء';
  static const String hijriDateLabel = 'التاريخ الهجري';
  static const String prayerLoadError =
      'تعذر حساب مواقيت اليوم — تحقق من اتصالك وحاول مرة أخرى.';
  static const String minutesRemainingSuffix = 'دقيقة';

  // Qibla
  static const String qiblaTitle = 'القبلة';
  static const String qiblaComingSoon =
      'بوصلة القبلة الحقيقية (بالاتجاه من موقعك) تأتي في مرحلة لاحقة — هذه شاشة تمهيدية فقط.';

  // Profile / settings
  static const String profileTitle = 'البروفايل';
  static const String settingsTitle = 'الإعدادات';
  static const String notSignedIn = 'لم تسجّل دخولك بعد';

  // Placeholders (M0 only — replaced by real data in later stages).
  static const String placeholderNote =
      'شاشة تجريبية في M0 — البيانات الحقيقية تأتي في المراحل التالية.';

  // Mushaf (M2)
  static const String mushafTitle = 'المصحف';
  static const String surahListTitle = 'فهرس السور';
  static const String jumpToPage = 'الانتقال إلى صفحة';
  static const String pageNumberLabel = 'رقم الصفحة';
  static const String goToPage = 'انتقال';
  static const String pageNumberInvalid = 'اكتب رقم صفحة بين 1 و 604.';
  static const String juzLabel = 'الجزء';
  static const String pageLabel = 'صفحة';
  static const String bookmarksTitle = 'الإشارات المرجعية';
  static const String noBookmarks =
      'لا توجد صفحات محفوظة بعد — احفظ أي صفحة من المصحف.';
  static const String bookmarkAdded = 'تم حفظ الصفحة في الإشارات المرجعية.';
  static const String bookmarkRemoved = 'تم حذف الصفحة من الإشارات المرجعية.';
  static const String bookmarkDelete = 'حذف الإشارة';
  static const String tafsirTitle = 'التفسير';
  static const String tafsirMuyassar = 'التفسير الميسر';
  static const String tafsirLoading = 'جارٍ تحميل التفسير...';
  static const String tafsirOffline =
      'لا يوجد اتصال بالإنترنت، وهذا التفسير غير محفوظ على جهازك بعد — جرّبه عند الاتصال وسيُحفظ تلقائيًا.';
  static const String tafsirError = 'تعذر تحميل التفسير — حاول مرة أخرى.';
  static const String ayahCopied = 'تم النسخ — شاركه من أي تطبيق.';
  static const String favouriteAdded = 'تمت الإضافة إلى المفضلة.';
  static const String favouriteRemoved = 'تمت الإزالة من المفضلة.';
  static const String recitationComing =
      'التلاوة تأتي في M3 — هنا تستمع للآية بأكثر من شيخ.';
  static const String repeatAyah = 'تكرار الآية';
  static const String repeatRange = 'تكرار نطاق';
  static const String repeatOff = 'إيقاف التكرار';
  static const String repeatSet = 'تم ضبط التكرار — التشغيل نفسه يأتي في M3.';
  static const String mushafLoadError = 'تعذر تحميل الصفحة — حاول مرة أخرى.';
  static const String surahLabel = 'سورة';
  static const String ayahLabel = 'آية';

  // Wird (M2)
  static const String wirdTitle = 'الورد اليومي';
  static const String wirdSetupTitle = 'إعداد الورد';
  static const String wirdModePages = 'صفحات';
  static const String wirdModeAhzab = 'أحزاب';
  static const String wirdModeAjzaa = 'أجزاء';
  static const String wirdAmountLabel = 'الكمية في اليوم';
  static const String wirdSaveSettings = 'حفظ الإعداد';
  static const String wirdSettingsSaved = 'تم حفظ إعداد الورد.';
  static const String khatmaInDaysPrefix = 'تختم في';
  static const String khatmaInDaysSuffix = 'يوم';
  static const String khatmaComplete = 'أكملت الختمة — ابدأ ختمة جديدة.';
  static const String wirdCompletedToday = 'تم الورد اليوم — تقبّل الله.';
  static const String wirdCompleteLocked =
      'اقرأ حتى نهاية الورد أولًا، ثم اضغط «أتممت القراءة».';
  static const String previousWirds = 'أوراد سابقة مكتملة';
  static const String upcomingWirds = 'أوراد متبقية في الختمة';
  static const String wirdProgressLabel = 'تقدّم الختمة';
  static const String wirdFromTo = 'من';
  static const String wirdTo = 'إلى';
  static const String wirdLoadError = 'تعذر تحميل الورد — حاول مرة أخرى.';

  // Location (M2)
  static const String locationFallbackNote =
      'تعذّر تحديد موقعك — تُحسب المواقيت للقاهرة.';

  // ---- M3: التنقل والمزيد ----
  static const String tabHome = 'الرئيسية';
  static const String tabMushaf = 'المصحف';
  static const String tabAdhkar = 'الأذكار';
  static const String tabWird = 'الورد';
  static const String tabMore = 'المزيد';
  static const String moreTitle = 'المزيد';
  static const String moreSearchHint = 'ابحث عن أي ميزة…';
  static const String moreGroupQuran = 'القرآن';
  static const String moreGroupWorship = 'العبادة';
  static const String moreGroupKnowledge = 'العلم والمعرفة';
  static const String moreGroupMyDay = 'يومي';
  static const String comingSoon = 'قريبًا';
  static const String comingSoonNote =
      'قريبًا بإذن الله — هذه الميزة في مرحلة لاحقة.';
  static const String featureTafsir = 'التفسير';
  static const String featureRecitation = 'التلاوة';
  static const String featureQuranSearch = 'البحث في القرآن';
  static const String featureKhatmaPlans = 'خطط الختمة';
  static const String featureDuas = 'الأدعية';
  static const String featureZakat = 'حاسبة الزكاة';
  static const String featureHijriCalendar = 'التقويم الهجري';
  static const String featureHadith = 'الحديث الشريف';
  static const String featureNawawi = 'الأربعون النووية';
  static const String featureSeerah = 'السيرة النبوية';
  static const String featureProphetsStories = 'قصص الأنبياء';
  static const String featureQuizzes = 'اختبارات';
  static const String featureHalaqat = 'الحلقات';
  static const String featureLeaderboard = 'لوحة الصدارة';

  // ---- M3: وردك اليوم والمحتوى اليومي ----
  static const String dailyChecklistTitle = 'وردك اليوم';
  static const String checklistMorning = 'أذكار الصباح';
  static const String checklistEvening = 'أذكار المساء';
  static const String checklistReadPage = 'قراءة صفحة من القرآن';
  static const String checklistPrayers = 'الصلوات الخمس';
  static const String checklistTasbih = 'مسبحة ١٠٠';
  static const String streakLabel = 'يوم متتالٍ';
  static const String streakTitle = 'سلسلة الالتزام';
  static const String dailyVerse = 'آية اليوم';
  static const String dailyHadith = 'حديث اليوم';
  static const String dailyName = 'اسم من أسماء الله';
  static const String dailyDua = 'دعاء اليوم';
  static const String dailyMessage = 'رسالة من القرآن';
  static const String shareText = 'مشاركة';
  static const String copiedForShare = 'تم النسخ — شاركه من أي تطبيق.';
  static const String dailyLoadError = 'تعذر تحميل محتوى اليوم.';

  // ---- M3: الأذكار ----
  static const String adhkarTitle = 'الأذكار';
  static const String adhkarSearchHint = 'ابحث في الأذكار…';
  static const String adhkarFeatured = 'أبواب مختارة';
  static const String adhkarAllHisn = 'كل أبواب حصن المسلم';
  static const String adhkarFavorites = 'أذكاري المفضلة';
  static const String adhkarNoFavorites =
      'لا توجد أذكار مفضلة بعد — اضغط القلب عند أي ذكر لحفظه هنا.';
  static const String adhkarNoResults = 'لا توجد نتائج مطابقة لبحثك.';
  static const String adhkarTapToCount = 'اضغط على الذكر للعدّ';
  static const String adhkarRestart = 'إعادة من البداية';
  static const String adhkarCompleted = 'أتممت هذا الباب — تقبّل الله.';
  static const String adhkarFontSize = 'حجم الخط';
  static const String adhkarSourceLabel = 'المصدر';
  static const String adhkarLoadError = 'تعذر تحميل الأذكار — حاول مرة أخرى.';
  static const String remainingCount = 'المتبقي';

  // ---- M3: المسبحة ----
  static const String tasbihTitle = 'المسبحة';
  static const String tasbihSession = 'هذه الجلسة';
  static const String tasbihLifetime = 'المجموع الكلي';
  static const String tasbihTarget = 'الهدف';
  static const String tasbihTargetReached = 'أتممت الهدف — تقبّل الله.';
  static const String tasbihResetSession = 'تصفير الجلسة';
  static const String tasbihTapHint = 'اضغط في أي مكان للعدّ';

  // ---- M3: أسماء الله الحسنى ----
  static const String namesTitle = 'أسماء الله الحسنى';
  static const String namesSearchHint = 'ابحث عن اسم…';
  static const String namesIntro =
      'وَلِلَّهِ الْأَسْمَاءُ الْحُسْنَىٰ فَادْعُوهُ بِهَا';
  static const String namesLoadError = 'تعذر تحميل الأسماء — حاول مرة أخرى.';

  // ---- M3: الإعدادات ----
  static const String settingsFontSize = 'حجم الخط';
  static const String fontSmall = 'صغير';
  static const String fontNormal = 'عادي';
  static const String fontLarge = 'كبير';
  static const String fontExtraLarge = 'كبير جدًا';
  static const String settingsTheme = 'المظهر';
  static const String themeLight = 'فاتح';
  static const String themeDark = 'داكن';
  static const String themeNightOnly = 'داكن ليلًا فقط (٦م–٦ص)';
  static const String themeAuto = 'تلقائي حسب الجهاز';
  static const String settingsHijriAdjust = 'تعديل التاريخ الهجري';
  static const String hijriAdjustNote =
      'قدّم التاريخ الهجري أو أخّره حتى يومين لموافقة رؤية الهلال في بلدك.';
  static const String hijriAdjustNone = 'بدون تعديل';
  static const String settingsSaved = 'تم حفظ الإعدادات.';

  // M3: بلاطات فهرس «المزيد» للشاشات المبنية فعلًا.
  static const String featureMushaf = 'المصحف';
  static const String featureBookmarks = 'الإشارات المرجعية';
  static const String featureWird = 'الورد اليومي';
  static const String featureAdhkar = 'الأذكار';
  static const String featureMorningAdhkar = 'أذكار الصباح';
  static const String featureEveningAdhkar = 'أذكار المساء';
  static const String featureTasbih = 'المسبحة';
  static const String featurePrayerTimes = 'مواقيت الصلاة';
  static const String featureQibla = 'القبلة';
  static const String featureNames = 'أسماء الله الحسنى';
  static const String featureDailyChecklist = 'وردك اليوم';
  static const String featureSettings = 'الإعدادات';
  static const String featureProfile = 'البروفايل';
  static const String moreNoResults = 'لا توجد ميزة بهذا الاسم.';
  static const String dailyChecklistComplete =
      'أتممت وردك اليوم كاملًا — تقبّل الله.';
  static const String dailyCardsTitle = 'محتوى اليوم';
  static const String settingsNightOnlyNote =
      'يتحول المظهر للداكن من ٦ مساءً حتى ٦ صباحًا تلقائيًا.';
}
