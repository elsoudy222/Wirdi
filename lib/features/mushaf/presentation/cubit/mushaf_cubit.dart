import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/database/local_db.dart';
import '../../../../core/error/failure.dart';
import '../../data/models/ayah.dart';
import '../../data/models/mushaf_page.dart';
import '../../data/models/surah_info.dart';
import '../../data/repositories/mushaf_repository.dart';
import 'mushaf_state.dart';

// Cubit المصحف: منطق تحميل الصفحات والتفسير والإشارات
// والمفضلة والتكرار. الشاشة تعرض فقط وتستدعي هذه الدوال.
//
// ملاحظتان:
// - «أبعد موضع وصل إليه القارئ» هو آخر آية في أبعد صفحة فتحها؛
//   الصفحة نفسها تُبلّغ WirdCubit بذلك عبر BlocListener (انظر
//   mushaf_page.dart) فيُحفظ التقدّم تلقائيًا أثناء القراءة.
// - التكرار هنا «اختيار» فقط: نحفظه في SharedPreferences،
//   والتشغيل الصوتي نفسه يأتي في M3.
class MushafCubit extends Cubit<MushafState> {
  MushafCubit(this._repository, this._localDb)
    : super(const MushafInitial()) {
    // استرجاع اختيار التكرار المحفوظ من الجلسة السابقة.
    final saved = _localDb.repeatPreference;
    _repeatMode = switch (saved.mode) {
      'ayah' => AyahRepeatMode.ayah,
      'range' => AyahRepeatMode.range,
      _ => AyahRepeatMode.off,
    };
    _repeatFromKey = saved.from;
    _repeatToKey = saved.to;
  }

  final MushafRepository _repository;
  final LocalDatabase _localDb;

  AyahRepeatMode _repeatMode = AyahRepeatMode.off;
  String? _repeatFromKey;
  String? _repeatToKey;

  // تحميل صفحة (1..604) مع إشارتها ومفضلاتها.
  // نعرض مؤشر التحميل فقط عند أول صفحة؛ أما التنقل بين الصفحات
  // فيبقي الصفحة الحالية ظاهرة حتى تصل الجديدة (تحميل محلي سريع).
  Future<void> loadPage(int page) async {
    if (page < 1 || page > 604) return;
    if (state is! MushafLoaded) emit(const MushafLoading());
    try {
      final content = await _repository.getPage(page);
      final bookmarked = await _repository.isBookmarked(page);
      final favourites = <String>{};
      for (final ayah in content.ayahs) {
        if (await _repository.isFavourite(ayah.surah, ayah.number)) {
          favourites.add(ayah.key);
        }
      }
      Ayah? repeatFrom;
      Ayah? repeatTo;
      if (_repeatMode == AyahRepeatMode.ayah && _repeatFromKey != null) {
        repeatFrom = _ayahFromKey(_repeatFromKey!);
      } else if (_repeatMode == AyahRepeatMode.range &&
          _repeatFromKey != null &&
          _repeatToKey != null) {
        repeatFrom = _ayahFromKey(_repeatFromKey!);
        repeatTo = _ayahFromKey(_repeatToKey!);
      }
      emit(
        MushafLoaded(
          page: page,
          info: content.info,
          ayahs: content.ayahs,
          surahNames: content.surahNames,
          isBookmarked: bookmarked,
          favourites: favourites,
          repeatMode: _repeatMode,
          repeatFrom: repeatFrom,
          repeatTo: repeatTo,
        ),
      );
    } on Failure catch (failure) {
      emit(MushafError(failure.message));
    } catch (_) {
      emit(const MushafError(AppStrings.mushafLoadError));
    }
  }

  // قائمة السور للفهرس (القفز لصفحة بداية السورة).
  Future<List<SurahInfo>> getSurahs() => _repository.getSurahs();

  // معلومات الصفحات المحفوظة (صفحة الإشارات المرجعية).
  Future<List<MushafPage>> getBookmarkedPages() =>
      _repository.getBookmarkedPages();

  // خريطة أسماء السور (لعرض أسماء السور في صفحة الإشارات).
  Future<Map<int, String>> getSurahNames() =>
      _repository.getSurahNames();

  // حذف إشارة مرجعية من صفحة الإشارات.
  Future<void> removeBookmark(int page) =>
      _repository.removeBookmark(page);

  // تبديل الإشارة المرجعية للصفحة الحالية.
  Future<void> toggleBookmark() async {
    final current = state;
    if (current is! MushafLoaded) return;
    await _repository.toggleBookmark(current.page);
    emit(
      current.copyWith(
        isBookmarked: await _repository.isBookmarked(current.page),
      ),
    );
  }

  // تبديل المفضلة لآية.
  Future<void> toggleFavourite(Ayah ayah) async {
    final current = state;
    if (current is! MushafLoaded) return;
    await _repository.toggleFavourite(ayah.surah, ayah.number);
    final favourites = Set<String>.of(current.favourites);
    if (favourites.contains(ayah.key)) {
      favourites.remove(ayah.key);
    } else {
      favourites.add(ayah.key);
    }
    emit(current.copyWith(favourites: favourites));
  }

  // تحميل تفسير آية (المحفوظ أولًا، ثم الشبكة) وعرضه في الـ sheet.
  Future<void> loadTafsir(Ayah ayah) async {
    final current = state;
    if (current is! MushafLoaded) return;
    emit(
      current.copyWith(
        tafsirSurah: ayah.surah,
        tafsirAyah: ayah.number,
        tafsirText: null,
        tafsirLoading: true,
        tafsirError: null,
      ),
    );
    try {
      final text = await _repository.getTafsir(ayah.surah, ayah.number);
      final latest = state;
      if (latest is MushafLoaded) {
        emit(latest.copyWith(tafsirText: text, tafsirLoading: false));
      }
    } on Failure catch (failure) {
      final latest = state;
      if (latest is MushafLoaded) {
        emit(
          latest.copyWith(tafsirLoading: false, tafsirError: failure.message),
        );
      }
    } catch (_) {
      final latest = state;
      if (latest is MushafLoaded) {
        emit(
          latest.copyWith(
            tafsirLoading: false,
            tafsirError: AppStrings.tafsirError,
          ),
        );
      }
    }
  }

  void clearTafsir() {
    final current = state;
    if (current is MushafLoaded) {
      emit(current.copyWith(clearTafsir: true));
    }
  }

  // --- التكرار (اختيار فقط — التشغيل في M3) ---

  Future<void> setRepeatAyah(Ayah ayah) async {
    _repeatMode = AyahRepeatMode.ayah;
    _repeatFromKey = ayah.key;
    _repeatToKey = null;
    await _localDb.saveRepeatPreference(mode: 'ayah', from: ayah.key);
    _emitRepeat();
  }

  Future<void> setRepeatRange(Ayah from, Ayah to) async {
    _repeatMode = AyahRepeatMode.range;
    _repeatFromKey = from.key;
    _repeatToKey = to.key;
    await _localDb.saveRepeatPreference(
      mode: 'range',
      from: from.key,
      to: to.key,
    );
    _emitRepeat();
  }

  Future<void> clearRepeat() async {
    _repeatMode = AyahRepeatMode.off;
    _repeatFromKey = null;
    _repeatToKey = null;
    await _localDb.saveRepeatPreference(mode: 'off');
    _emitRepeat();
  }

  void _emitRepeat() {
    final current = state;
    if (current is! MushafLoaded) return;
    emit(
      current.copyWith(
        repeatMode: _repeatMode,
        repeatFrom: _ayahFromKeyOrNull(_repeatFromKey),
        repeatTo: _ayahFromKeyOrNull(_repeatToKey),
        clearRepeat: _repeatMode == AyahRepeatMode.off,
      ),
    );
  }

  // مفتاح «سورة:آية» → آية (نبحث عنها في الصفحة الحالية فقط؛
  // خارجها نرجع null لأن نطاق التكرار يُعرض في صفحته).
  Ayah? _ayahFromKeyOrNull(String? key) {
    if (key == null) return null;
    return _ayahFromKey(key);
  }

  Ayah? _ayahFromKey(String key) {
    final current = state;
    if (current is! MushafLoaded) return null;
    final parts = key.split(':');
    if (parts.length != 2) return null;
    final surah = int.tryParse(parts[0]);
    final ayah = int.tryParse(parts[1]);
    if (surah == null || ayah == null) return null;
    for (final item in current.ayahs) {
      if (item.surah == surah && item.number == ayah) return item;
    }
    return null;
  }
}
