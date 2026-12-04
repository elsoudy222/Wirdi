import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

// قاعدة بيانات التطبيق المحلية (Drift / SQLite) — أُضيفت في M2.
//
// الفكرة: كل بيانات المصحف والورد تُحفظ على الجهاز، فيعمل التطبيق
// أوفلاين بالكامل. SharedPreferences (LocalDatabase) يبقى للإعدادات
// الصغيرة فقط (onboarding + الحساب التجريبي)، أما جداول القرآن
// والتفسير والورد فهنا.
//
// ملاحظة: أسماء صفوف Drift مخصصة (مثل AyahRow) لأن أسماء الموديلات
// (Ayah, MushafPage...) محجوزة لطبقة الـ models في كل ميزة.

// آية واحدة من النص العثماني. المفتاح الأساسي مركّب (السورة + الآية).
@DataClassName('AyahRow')
class Ayahs extends Table {
  // رقم السورة 1..114.
  IntColumn get surah => integer()();
  // رقم الآية داخل السورة.
  IntColumn get ayah => integer()();
  // رقم الصفحة في المصحف المدني 1..604.
  IntColumn get page => integer()();
  // رقم الجزء 1..30.
  IntColumn get juz => integer()();
  // نص الآية العثماني كما هو، بدون أي تعديل.
  // (الاسم ayahText لا text، لأن text() دالة بناء الأعمدة في Drift
  // فلا يصح أن يحمل العمود الاسم نفسه.)
  TextColumn get ayahText => text()();

  @override
  Set<Column> get primaryKey => {surah, ayah};
}

// بيانات السور (الاسم وعدد الآيات وصفحة البداية) — تُملأ من ملف JSON
// عند أول تشغيل، حتى لا نضطر لقراءة الملف في كل مرة نعرض قائمة السور.
@DataClassName('SurahRow')
class Surahs extends Table {
  // رقم السورة 1..114.
  IntColumn get number => integer()();
  // اسم السورة بالعربية، مثل «البَقَرَةِ».
  TextColumn get name => text()();
  // عدد آيات السورة.
  IntColumn get ayahCount => integer()();
  // صفحة بداية السورة في المصحف.
  IntColumn get startPage => integer()();

  @override
  Set<Column> get primaryKey => {number};
}

// تقسيم المصحف إلى 604 صفحات: كل صفحة من أي سورة/آية إلى أي سورة/آية.
@DataClassName('MushafPageRow')
class MushafPages extends Table {
  // رقم الصفحة 1..604.
  IntColumn get page => integer()();
  // أول آية في الصفحة.
  IntColumn get firstSurah => integer()();
  IntColumn get firstAyah => integer()();
  // آخر آية في الصفحة.
  IntColumn get lastSurah => integer()();
  IntColumn get lastAyah => integer()();
  // الجزء الذي تبدأ به الصفحة.
  IntColumn get juz => integer()();

  @override
  Set<Column> get primaryKey => {page};
}

// صفحات حفظها المستخدم كإشارة مرجعية (علامة).
@DataClassName('BookmarkRow')
class Bookmarks extends Table {
  // رقم الصفحة المحفوظة.
  IntColumn get page => integer()();
  // وقت الحفظ.
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {page};
}

// آيات حفظها المستخدم كمفضلة.
@DataClassName('FavouriteRow')
class Favourites extends Table {
  IntColumn get surah => integer()();
  IntColumn get ayah => integer()();

  @override
  Set<Column> get primaryKey => {surah, ayah};
}

// تفسير الآيات المخزّن مؤقتًا (cache) بعد جلبه من Quran.com.
// يُحفظ هنا حتى يعمل التفسير أوفلاين بعد أول مرة.
@DataClassName('TafsirRow')
class Tafsirs extends Table {
  IntColumn get surah => integer()();
  IntColumn get ayah => integer()();
  // نص التفسير (التفسير الميسر) بعد إزالة وسوم HTML منه.
  // (الاسم tafsirText لا text، لنفس سبب عمود ayahText أعلاه.)
  TextColumn get tafsirText => text()();
  // وقت التخزين.
  DateTimeColumn get cachedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {surah, ayah};
}

// إعدادات الورد اليومي — صف واحد فقط (id = 1).
@DataClassName('WirdSettingRow')
class WirdSettings extends Table {
  // ثابت = 1؛ الجدول يحمل صفًا واحدًا فقط.
  IntColumn get id => integer()();
  // نمط الورد: 'pages' أو 'ahzab' أو 'ajzaa'.
  TextColumn get mode => text()();
  // الكمية: عدد الصفحات أو الأحزاب أو الأجزاء في اليوم.
  IntColumn get amount => integer()();
  // صفحة بداية الختمة (عادة 1).
  IntColumn get startPage => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// تقدّم الورد لكل يوم — صف لكل يوم بصيغة 'YYYY-MM-DD'.
// يكمل LocalDatabase (الموضع الأخير) لا يلغيه: هذا الجدول يحفظ
// تقدّم اليوم كاملًا (من/إلى + آخر موضع + الإتمام).
@DataClassName('WirdProgressRow')
class WirdProgress extends Table {
  // اليوم بصيغة 'YYYY-MM-DD'.
  TextColumn get day => text()();
  // نطاق ورد اليوم (صفحات).
  IntColumn get fromPage => integer()();
  IntColumn get toPage => integer()();
  // آخر موضع وصل إليه المستخدم (يُحدَّث تلقائيًا أثناء القراءة).
  IntColumn get lastPageReached => integer()();
  IntColumn get lastSurah => integer()();
  IntColumn get lastAyah => integer()();
  // هل ضغط المستخدم «أتممت القراءة» بعد وصوله لنهاية الورد؟
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
  // وقت الإتمام (null قبل الإتمام).
  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {day};
}

/// قاعدة بيانات Drift.
///
/// - في التطبيق: [AppDatabase.new] يفتح ملف SQLite عبر drift_flutter.
/// - في الاختبارات: [AppDatabase.forTesting] مع قاعدة ذاكرة
///   (NativeDatabase.memory) حتى لا تلمس الاختبارات ملفات الجهاز.
@DriftDatabase(
  tables: [
    Ayahs,
    Surahs,
    MushafPages,
    Bookmarks,
    Favourites,
    Tafsirs,
    WirdSettings,
    WirdProgress,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'wirdi'));

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}
