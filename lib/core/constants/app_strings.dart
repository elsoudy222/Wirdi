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

  // Placeholders (M0 only — replaced by real data in later stages).
  static const String placeholderNote =
      'شاشة تجريبية في M0 — البيانات الحقيقية تأتي في المراحل التالية.';
}
