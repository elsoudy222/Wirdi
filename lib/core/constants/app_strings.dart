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
  static const String prayerTimesSourceLocal = 'محسوبة على جهازك — الطريقة المصرية';
  static const String prayerTimesSourceRemote = 'من خدمة Aladhan — تحقق عند الاتصال';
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
  static const String authErrorEmailInvalid = 'صيغة البريد الإلكتروني غير صحيحة.';
  static const String authErrorPasswordRequired = 'من فضلك اكتب كلمة المرور.';
  static const String authErrorPasswordShort =
      'كلمة المرور قصيرة — 6 أحرف على الأقل.';
  static const String authErrorSignInFailed =
      'تعذر تسجيل الدخول — تحقق من البريد وكلمة المرور.';
  static const String authErrorSignUpFailed = 'تعذر إنشاء الحساب — حاول مرة أخرى.';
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
}
