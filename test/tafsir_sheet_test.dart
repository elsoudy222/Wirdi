// Hotfix tests (2026-12-04): opening the tafsir sheet used to throw
// «Could not find the correct Provider<MushafCubit>», because a modal
// bottom sheet builds in a new route context that is not under the
// page's BlocProvider, and the Mushaf header Row could overflow on
// narrow screens with large system text.
//
// Both tests pump the real MushafPage with a fake repository, so the
// exact user flow is exercised: load page -> request tafsir -> the
// sheet must open and show the tafsir text without any FlutterError.
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wirdi/core/database/local_db.dart';
import 'package:wirdi/core/di/injection.dart';
import 'package:wirdi/features/mushaf/data/models/ayah.dart';
import 'package:wirdi/features/mushaf/data/models/mushaf_page.dart';
import 'package:wirdi/features/mushaf/data/models/surah_info.dart';
import 'package:wirdi/features/mushaf/data/repositories/mushaf_repository.dart';
import 'package:wirdi/features/mushaf/presentation/cubit/mushaf_cubit.dart';
import 'package:wirdi/features/mushaf/presentation/pages/mushaf_page.dart'
    as mushaf_page;
import 'package:wirdi/features/wird/data/models/wird_progress.dart';
import 'package:wirdi/features/wird/data/models/wird_settings.dart';
import 'package:wirdi/features/wird/data/repositories/wird_repository.dart';
import 'package:wirdi/features/wird/presentation/cubit/wird_cubit.dart';

const _ayah = Ayah(
  surah: 1,
  number: 1,
  page: 1,
  juz: 1,
  text: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
);

// مستودع مصحف وهمي: صفحة 1 بآية واحدة وتفسير ثابت.
class FakeMushafRepository implements MushafRepository {
  @override
  Future<MushafPageContent> getPage(int page) async {
    return const MushafPageContent(
      info: MushafPage(
        page: 1,
        firstSurah: 1,
        firstAyah: 1,
        lastSurah: 1,
        lastAyah: 7,
        juz: 1,
      ),
      ayahs: [_ayah],
      surahNames: {1: 'الفاتحة'},
    );
  }

  @override
  Future<String> getTafsir(int surah, int ayah) async {
    return 'هذا تفسير تجريبي للآية.';
  }

  @override
  Future<List<SurahInfo>> getSurahs() async => const [];

  @override
  Future<Map<int, String>> getSurahNames() async => const {1: 'الفاتحة'};

  @override
  Future<List<int>> getBookmarkPages() async => const [];

  @override
  Future<List<MushafPage>> getBookmarkedPages() async => const [];

  @override
  Future<bool> isBookmarked(int page) async => false;

  @override
  Future<void> toggleBookmark(int page) async {}

  @override
  Future<void> removeBookmark(int page) async {}

  @override
  Future<List<Ayah>> getFavourites() async => const [];

  @override
  Future<bool> isFavourite(int surah, int ayah) async => false;

  @override
  Future<void> toggleFavourite(int surah, int ayah) async {}
}

// مستودع ورد وهمي: لا يُستدعى في هذه الاختبارات، لأن الـ
// WirdCubit يبقى في حالته الأولية فيتخطى حفظ التقدّم.
class FakeWirdRepository implements WirdRepository {
  @override
  Future<WirdSettings> getSettings() async =>
      throw UnimplementedError();

  @override
  Future<void> saveSettings(WirdSettings settings) async =>
      throw UnimplementedError();

  @override
  Future<TodayWird> getTodayWird() async => throw UnimplementedError();

  @override
  Future<WirdProgress> reportReadingProgress({
    required int surah,
    required int ayah,
    required int page,
  }) async => throw UnimplementedError();

  @override
  Future<WirdProgress> completeToday() async =>
      throw UnimplementedError();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    // reset() is async: await it, or it can wipe the registration
    // made right after it.
    await sl.reset();
    // Lazy singleton (not factory): the page's BlocProvider and
    // this test must share the SAME cubit instance, otherwise
    // loadTafsir() below would hit a fresh, unloaded cubit.
    sl.registerLazySingleton<MushafCubit>(
      () => MushafCubit(FakeMushafRepository(), LocalDatabase()),
    );
  });

  tearDown(() async {
    await sl.reset();
  });

  Future<void> pumpMushaf(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<WirdCubit>.value(
          value: WirdCubit(FakeWirdRepository()),
          child: const mushaf_page.MushafPage(initialPage: 1),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('tafsir sheet opens and shows the tafsir text',
      (tester) async {
    await pumpMushaf(tester);

    // الصفحة ظهرت بالآية (نص المصحف RichText، فيلزم findRichText).
    expect(
      find.textContaining('بِسْمِ', findRichText: true),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    // طلب التفسير كما يحدث عند النقر على الآية: الـ sheet يجب
    // أن يفتح ويعرض النص، دون خطأ Provider.
    await sl<MushafCubit>().loadTafsir(_ayah);
    await tester.pumpAndSettle();

    expect(find.text('هذا تفسير تجريبي للآية.'), findsOneWidget);
    expect(find.textContaining('التفسير'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'mushaf header does not overflow on a narrow screen with large text',
      (tester) async {
    // شاشة ضيقة منطقيًا (360) مع تكبير خط النظام 1.3 — إعداد
    // واقعي (الوضع الافتراضي لكثافة البكسل في الاختبار 3.0،
    // فلازم ضبطها على 1.0 وإلا صار العرض المنطقي 107 فقط).
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.platformDispatcher.textScaleFactorTestValue = 1.0;
    });

    await pumpMushaf(tester);

    expect(
      find.textContaining('بِسْمِ', findRichText: true),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
