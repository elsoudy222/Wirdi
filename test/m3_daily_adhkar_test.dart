// M3 tests: قائمة «وردك اليوم» والسلسلة، حتمية المحتوى اليومي،
// عدّاد الأذكار والانتقال التلقائي والمفضلة والبحث، مجاميع
// المسبحة، بحث أسماء الله، وحفظ الإعدادات.
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wirdi/core/database/local_db.dart';
import 'package:wirdi/features/adhkar/data/datasources/adhkar_local_datasource.dart';
import 'package:wirdi/features/adhkar/data/models/adhkar_category.dart';
import 'package:wirdi/features/adhkar/data/repositories/adhkar_repository.dart';
import 'package:wirdi/features/adhkar/presentation/cubit/adhkar_cubit.dart';
import 'package:wirdi/features/daily/data/datasources/daily_local_datasource.dart';
import 'package:wirdi/features/daily/data/models/daily_checklist.dart';
import 'package:wirdi/features/daily/data/models/daily_content.dart';
import 'package:wirdi/features/daily/data/repositories/daily_repository.dart';
import 'package:wirdi/features/names/data/datasources/names_local_datasource.dart';
import 'package:wirdi/features/names/data/repositories/names_repository.dart';
import 'package:wirdi/features/settings/data/models/app_settings.dart';
import 'package:wirdi/features/settings/data/repositories/settings_repository.dart';
import 'package:wirdi/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:wirdi/features/tasbih/data/repositories/tasbih_repository.dart';
import 'package:wirdi/features/tasbih/presentation/cubit/tasbih_cubit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late LocalDatabase db;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = LocalDatabase();
    await db.init();
  });

  DailyRepository dailyRepository() => DailyRepositoryImpl(
    DailyLocalDataSource(),
    NamesRepositoryImpl(NamesLocalDataSource()),
    db,
  );

  group('قائمة وردك اليوم', () {
    test('التعليم يُحفظ لكل يوم على حدة', () async {
      final repo = dailyRepository();
      final today = DateTime(2026, 12, 16);
      final tomorrow = DateTime(2026, 12, 17);

      await repo.setChecklistItem(
        today,
        DailyChecklistItem.morningAdhkar,
        true,
      );
      await repo.setChecklistItem(today, DailyChecklistItem.readPage, true);

      expect(repo.checklistFor(today), {
        DailyChecklistItem.morningAdhkar,
        DailyChecklistItem.readPage,
      });
      expect(repo.checklistFor(tomorrow), isEmpty);

      await repo.setChecklistItem(
        today,
        DailyChecklistItem.morningAdhkar,
        false,
      );
      expect(repo.checklistFor(today), {DailyChecklistItem.readPage});
    });

    test('إتمام القائمة كلها يسجل اليوم في السلسلة', () async {
      final repo = dailyRepository();
      final today = DateTime(2026, 12, 16);
      for (final item in DailyChecklistItem.values) {
        await repo.setChecklistItem(today, item, true);
      }
      expect(repo.streakFor(today), 1);
    });
  });

  group('سلسلة الالتزام', () {
    test('أيام متتالية منتهية اليوم', () {
      final days = {'2026-12-14', '2026-12-15', '2026-12-16'};
      expect(calculateStreak(days, DateTime(2026, 12, 16)), 3);
    });

    test('لا تنكسر قبل إتمام اليوم (تنتهي أمس)', () {
      final days = {'2026-12-14', '2026-12-15'};
      expect(calculateStreak(days, DateTime(2026, 12, 16)), 2);
    });

    test('فجوة تكسر السلسلة', () {
      final days = {'2026-12-13', '2026-12-15', '2026-12-16'};
      expect(calculateStreak(days, DateTime(2026, 12, 16)), 2);
      expect(calculateStreak(days, DateTime(2026, 12, 18)), 0);
      expect(calculateStreak(const {}, DateTime(2026, 12, 16)), 0);
    });
  });

  group('المحتوى اليومي الحتمي', () {
    test('نفس اليوم نفس الاختيار، واليوم التالي يتبدل', () {
      final morning = DateTime(2026, 12, 16, 6);
      final night = DateTime(2026, 12, 16, 23);
      final tomorrow = DateTime(2026, 12, 17, 6);
      expect(dailyIndex(morning, 51), dailyIndex(night, 51));
      expect(dailyIndex(tomorrow, 51), isNot(dailyIndex(morning, 51)));
    });

    test('محتوى اليوم ثابت عند تكرار الطلب ويشمل البطاقات الخمس', () async {
      final repo = dailyRepository();
      final date = DateTime(2026, 12, 16);
      final first = await repo.contentFor(date);
      final second = await repo.contentFor(date);
      expect(first.verse, second.verse);
      expect(first.hadith, second.hadith);
      expect(first.name, second.name);
      expect(first.dua, second.dua);
      expect(first.message, second.message);
      expect(first.verse.text, isNotEmpty);
      expect(first.hadith.source, isNotEmpty);
      expect(first.name.number, inInclusiveRange(1, 99));
    });
  });

  group('الأذكار', () {
    AdhkarCategory sample() => const AdhkarCategory(
      id: 'morning',
      title: 'أذكار الصباح',
      icon: 'wb_sunny',
      featured: true,
      items: [
        Dhikr(text: 'سبحان الله', count: 3, source: 'مسلم'),
        Dhikr(text: 'الحمد لله', count: 1, source: 'مسلم'),
      ],
    );

    test('العدّ التنازلي ينتقل تلقائيًا ثم يُتم الباب', () {
      final repo = AdhkarRepositoryImpl(AdhkarLocalDataSource(), db);
      final cubit = AdhkarSessionCubit(repo, sample());
      expect(cubit.state.remaining, 3);
      cubit.tap();
      cubit.tap();
      expect(cubit.state.index, 0);
      expect(cubit.state.remaining, 1);
      cubit.tap(); // أتم الأول → انتقل للثاني
      expect(cubit.state.index, 1);
      expect(cubit.state.remaining, 1);
      expect(cubit.state.completed, isFalse);
      cubit.tap(); // أتم الباب
      expect(cubit.state.completed, isTrue);
      cubit.restart();
      expect(cubit.state.index, 0);
      expect(cubit.state.remaining, 3);
      expect(cubit.state.completed, isFalse);
      cubit.close();
    });

    test('المفضلة تُحفظ وتُلغى', () async {
      final repo = AdhkarRepositoryImpl(AdhkarLocalDataSource(), db);
      expect(repo.isFavorite('morning:0'), isFalse);
      await repo.toggleFavorite('morning:0');
      expect(repo.isFavorite('morning:0'), isTrue);
      await repo.toggleFavorite('morning:0');
      expect(repo.isFavorite('morning:0'), isFalse);
    });

    test('البحث يتجاهل التشكيل', () {
      final hits = AdhkarRepositoryImpl.searchIn([sample()], 'سبحان');
      expect(hits.length, 1);
      expect(hits.single.index, 0);
      expect(AdhkarRepositoryImpl.searchIn([sample()], 'غير موجود'), isEmpty);
    });

    test('البيانات المضمّنة فيها الأبواب المختارة وكل الحصن', () async {
      final repo = AdhkarRepositoryImpl(AdhkarLocalDataSource(), db);
      final categories = await repo.getCategories();
      final featuredIds = categories
          .where((c) => c.featured)
          .map((c) => c.id)
          .toSet();
      expect(
        featuredIds,
        containsAll([
          'morning',
          'evening',
          'afterPrayer',
          'sleep',
          'waking',
          'mosque',
          'travel',
          'food',
          'home',
          'quranic',
          'ruqyah',
        ]),
      );
      // أبواب حصن المسلم الكاملة موجودة أيضًا.
      expect(categories.length, greaterThan(100));
      final morning = await repo.getCategory('morning');
      expect(morning!.items, isNotEmpty);
    });
  });

  group('المسبحة', () {
    test('المجاميع الكلية تُحفظ وبلوغ الهدف يُعلَّم', () async {
      final repo = TasbihRepositoryImpl(db);
      final cubit = TasbihCubit(repo);
      await cubit.setTarget(3);
      await cubit.tap();
      await cubit.tap();
      expect(cubit.state.targetJustReached, isFalse);
      await cubit.tap();
      expect(cubit.state.sessionCount, 3);
      expect(cubit.state.targetJustReached, isTrue);
      expect(cubit.state.lifetimeForPhrase, 3);

      // جلسة جديدة تقرأ المجموع المحفوظ والهدف الأخير.
      final restored = TasbihCubit(TasbihRepositoryImpl(db));
      expect(restored.state.lifetimeForPhrase, 3);
      expect(restored.state.target, 3);
      expect(restored.state.sessionCount, 0);
      await cubit.close();
      await restored.close();
    });

    test('ثمانية أذكار جاهزة على الأقل', () {
      expect(tasbihPhrases.length, greaterThanOrEqualTo(8));
      expect(tasbihTargets, containsAll([33, 100, 1000, 0]));
    });
  });

  group('أسماء الله الحسنى', () {
    test('٩٩ اسمًا والبحث بدون تشكيل يعمل', () async {
      final repo = NamesRepositoryImpl(NamesLocalDataSource());
      final names = await repo.getNames();
      expect(names.length, 99);
      expect(names.first.number, 1);
      expect(names.last.number, 99);
      expect(names.every((n) => n.meaning.isNotEmpty), isTrue);

      final hits = await repo.search('الرحمن');
      expect(hits, isNotEmpty);
      expect(NamesRepositoryImpl.normalizeArabic('الرَّحْمَنُ'), 'الرحمن');
    });
  });

  group('الإعدادات', () {
    test('تُحفظ وتُقرأ من جديد', () async {
      final repo = SettingsRepositoryImpl(db);
      await repo.saveFontSize(AppFontSize.large);
      await repo.saveThemeChoice(AppThemeChoice.nightOnly);
      await repo.saveHijriAdjust(2);
      final loaded = SettingsRepositoryImpl(db).load();
      expect(loaded.fontSize, AppFontSize.large);
      expect(loaded.themeChoice, AppThemeChoice.nightOnly);
      expect(loaded.hijriAdjustDays, 2);
    });

    test('تعديل الهجري محصور بين −2 و+2', () async {
      final repo = SettingsRepositoryImpl(db);
      await repo.saveHijriAdjust(9);
      expect(repo.load().hijriAdjustDays, 2);
      await repo.saveHijriAdjust(-9);
      expect(repo.load().hijriAdjustDays, -2);
    });

    test('الداكن ليلًا فقط: ٦م–٦ص', () {
      expect(
        AppThemeChoice.nightOnly.isDarkAt(
          DateTime(2026, 12, 16, 19),
          platformDark: false,
        ),
        isTrue,
      );
      expect(
        AppThemeChoice.nightOnly.isDarkAt(
          DateTime(2026, 12, 16, 5),
          platformDark: false,
        ),
        isTrue,
      );
      expect(
        AppThemeChoice.nightOnly.isDarkAt(
          DateTime(2026, 12, 16, 12),
          platformDark: true,
        ),
        isFalse,
      );
      expect(
        AppThemeChoice.auto.isDarkAt(
          DateTime(2026, 12, 16, 12),
          platformDark: true,
        ),
        isTrue,
      );
      expect(
        AppThemeChoice.light.isDarkAt(
          DateTime(2026, 12, 16, 23),
          platformDark: true,
        ),
        isFalse,
      );
    });

    test('درجات حجم الخط', () {
      expect(AppFontSize.small.scale, lessThan(1));
      expect(AppFontSize.normal.scale, 1);
      expect(AppFontSize.large.scale, greaterThan(1));
      expect(
        AppFontSize.extraLarge.scale,
        greaterThan(AppFontSize.large.scale),
      );
    });

    test('Cubit الإعدادات يطبق ويحفظ', () async {
      final cubit = SettingsCubit(
        SettingsRepositoryImpl(db),
        platformDark: () => true,
        now: () => DateTime(2026, 12, 16, 12),
      );
      cubit.load();
      expect(cubit.state.isDark, isFalse);
      await cubit.setThemeChoice(AppThemeChoice.auto);
      expect(cubit.state.isDark, isTrue);
      await cubit.setFontSize(AppFontSize.extraLarge);
      expect(cubit.state.settings.fontSize, AppFontSize.extraLarge);
      await cubit.setHijriAdjust(5);
      expect(cubit.state.settings.hijriAdjustDays, 2);
      expect(
        SettingsRepositoryImpl(db).load().fontSize,
        AppFontSize.extraLarge,
      );
      await cubit.close();
    });
  });
}
