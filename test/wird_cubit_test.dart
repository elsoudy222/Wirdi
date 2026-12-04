// M2 tests: Wird completion rule (two conditions together) and
// the khatma math (pages per wird -> days to finish 604 pages).
import 'package:flutter_test/flutter_test.dart';
import 'package:wirdi/features/wird/data/models/wird_progress.dart';
import 'package:wirdi/features/wird/data/models/wird_settings.dart';
import 'package:wirdi/features/wird/data/repositories/wird_repository.dart';
import 'package:wirdi/features/wird/presentation/cubit/wird_cubit.dart';
import 'package:wirdi/features/wird/presentation/cubit/wird_state.dart';

// ورد وهمي ثابت: من الصفحة 1 إلى الصفحة 21، وآخر آية فيه
// البقرة 141. يُستخدم لاختبار قاعدة الإتمام دون قاعدة بيانات.
TodayWird _fakeToday({WirdProgress? progress}) {
  return TodayWird(
    settings: const WirdSettings(mode: WirdMode.pages, amount: 20),
    progress:
        progress ??
        const WirdProgress(
          day: '2026-12-04',
          fromPage: 1,
          toPage: 21,
          lastPageReached: 0,
          lastSurah: 1,
          lastAyah: 1,
          completed: false,
        ),
    fromSurah: 1,
    fromAyah: 1,
    toSurah: 2,
    toAyah: 141,
    fromSurahName: 'الفاتحة',
    toSurahName: 'البقرة',
    previousCompletedCount: 0,
    upcomingCount: 29,
  );
}

// مستودع وهمي في الذاكرة: يحفظ التقدّم ويعدّ استدعاءات الإتمام.
class FakeWirdRepository implements WirdRepository {
  FakeWirdRepository() : today = _fakeToday();

  TodayWird today;
  int completeCalls = 0;

  @override
  Future<WirdSettings> getSettings() async => today.settings;

  @override
  Future<void> saveSettings(WirdSettings settings) async {}

  @override
  Future<TodayWird> getTodayWird() async => today;

  @override
  Future<WirdProgress> reportReadingProgress({
    required int surah,
    required int ayah,
    required int page,
  }) async {
    final updated = today.progress.copyWith(
      lastPageReached: page,
      lastSurah: surah,
      lastAyah: ayah,
    );
    today = today.copyWith(progress: updated);
    return updated;
  }

  @override
  Future<WirdProgress> completeToday() async {
    completeCalls++;
    final completed = today.progress.copyWith(
      completed: true,
      completedAt: DateTime(2026, 12, 4, 12),
    );
    today = today.copyWith(progress: completed);
    return completed;
  }
}

void main() {
  late FakeWirdRepository repository;
  late WirdCubit cubit;

  setUp(() async {
    repository = FakeWirdRepository();
    cubit = WirdCubit(repository);
    await cubit.load();
    expect(cubit.state, isA<WirdLoaded>());
  });

  tearDown(() async {
    await cubit.close();
  });

  group('khatma math (WirdSettings)', () {
    test('20 pages a day finishes the 604 pages in 31 days', () {
      expect(
        const WirdSettings(mode: WirdMode.pages, amount: 20).khatmaDays,
        31,
      );
    });

    test('2 ahzab a day is 20 pages, so also 31 days', () {
      final settings = const WirdSettings(mode: WirdMode.ahzab, amount: 2);
      expect(settings.pagesPerWird, 20);
      expect(settings.khatmaDays, 31);
    });

    test('1 juz a day is 20 pages, so also 31 days', () {
      final settings = const WirdSettings(mode: WirdMode.ajzaa, amount: 1);
      expect(settings.pagesPerWird, 20);
      expect(settings.khatmaDays, 31);
    });

    test('1 page a day needs 604 days', () {
      expect(
        const WirdSettings(mode: WirdMode.pages, amount: 1).khatmaDays,
        604,
      );
    });

    test('30 pages a day needs 21 days (604 / 30 rounds up)', () {
      expect(
        const WirdSettings(mode: WirdMode.pages, amount: 30).khatmaDays,
        21,
      );
    });
  });

  group('completion rule: reaching the end AND tapping', () {
    test('the button starts locked', () {
      final state = cubit.state as WirdLoaded;
      expect(state.canComplete, isFalse);
      expect(state.today.progress.completed, isFalse);
    });

    test('reaching the end alone does NOT complete the wird', () async {
      await cubit.reportReadingProgress(surah: 2, ayah: 141, page: 21);
      final state = cubit.state as WirdLoaded;
      expect(state.canComplete, isTrue);
      expect(state.today.progress.completed, isFalse);
      expect(repository.completeCalls, 0);
    });

    test('tapping alone without reaching the end does NOT complete', () async {
      await cubit.completeWird();
      final state = cubit.state as WirdLoaded;
      expect(state.today.progress.completed, isFalse);
      expect(repository.completeCalls, 0);
    });

    test('reaching the end AND tapping completes the wird', () async {
      await cubit.reportReadingProgress(surah: 2, ayah: 141, page: 21);
      await cubit.completeWird();
      final state = cubit.state as WirdLoaded;
      expect(state.today.progress.completed, isTrue);
      expect(state.today.progress.completedAt, isNotNull);
      expect(repository.completeCalls, 1);
    });

    test('reaching a page before the end does not unlock the button', () async {
      await cubit.reportReadingProgress(surah: 2, ayah: 100, page: 20);
      final state = cubit.state as WirdLoaded;
      expect(state.canComplete, isFalse);
    });
  });
}
