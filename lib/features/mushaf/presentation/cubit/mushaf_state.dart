import 'package:equatable/equatable.dart';

import '../../data/models/ayah.dart';
import '../../data/models/mushaf_page.dart';

// نمط التكرار الذي اختاره المستخدم (التشغيل نفسه في M3،
// وهنا نحفظ الاختيار فقط — انظر MushafCubit).
enum AyahRepeatMode { off, ayah, range }

// حالات المصحف. الشاشة تتفاعل معها فقط؛ لا حسابات فيها.
abstract class MushafState extends Equatable {
  const MushafState();

  @override
  List<Object?> get props => [];
}

class MushafInitial extends MushafState {
  const MushafInitial();
}

class MushafLoading extends MushafState {
  const MushafLoading();
}

class MushafLoaded extends MushafState {
  const MushafLoaded({
    required this.page,
    required this.info,
    required this.ayahs,
    required this.surahNames,
    required this.isBookmarked,
    required this.favourites,
    this.tafsirSurah,
    this.tafsirAyah,
    this.tafsirText,
    this.tafsirLoading = false,
    this.tafsirError,
    this.repeatMode = AyahRepeatMode.off,
    this.repeatFrom,
    this.repeatTo,
  });

  // رقم الصفحة المعروضة 1..604.
  final int page;
  final MushafPage info;
  final List<Ayah> ayahs;
  // رقم السورة ← اسمها (لرأس الصفحة).
  final Map<int, String> surahNames;
  // هل الصفحة محفوظة في الإشارات المرجعية؟
  final bool isBookmarked;
  // مفاتيح الآيات المفضلة («سورة:آية») في الصفحة الحالية.
  final Set<String> favourites;

  // التفسير المعروض حاليًا في الـ bottom sheet (إن وُجد).
  final int? tafsirSurah;
  final int? tafsirAyah;
  final String? tafsirText;
  final bool tafsirLoading;
  final String? tafsirError;

  // اختيار التكرار المحفوظ (M3 يشغّله).
  final AyahRepeatMode repeatMode;
  final Ayah? repeatFrom;
  final Ayah? repeatTo;

  // آخر آية في الصفحة — أبعد موضع يصل إليه القارئ بفتحها.
  Ayah get lastAyah => ayahs.last;

  MushafLoaded copyWith({
    int? page,
    MushafPage? info,
    List<Ayah>? ayahs,
    Map<int, String>? surahNames,
    bool? isBookmarked,
    Set<String>? favourites,
    int? tafsirSurah,
    int? tafsirAyah,
    String? tafsirText,
    bool? tafsirLoading,
    String? tafsirError,
    AyahRepeatMode? repeatMode,
    Ayah? repeatFrom,
    Ayah? repeatTo,
    bool clearTafsir = false,
    bool clearRepeat = false,
  }) {
    return MushafLoaded(
      page: page ?? this.page,
      info: info ?? this.info,
      ayahs: ayahs ?? this.ayahs,
      surahNames: surahNames ?? this.surahNames,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      favourites: favourites ?? this.favourites,
      tafsirSurah: clearTafsir ? null : (tafsirSurah ?? this.tafsirSurah),
      tafsirAyah: clearTafsir ? null : (tafsirAyah ?? this.tafsirAyah),
      tafsirText: clearTafsir ? null : (tafsirText ?? this.tafsirText),
      tafsirLoading: tafsirLoading ?? this.tafsirLoading,
      tafsirError: clearTafsir ? null : (tafsirError ?? this.tafsirError),
      repeatMode: repeatMode ?? this.repeatMode,
      repeatFrom: clearRepeat ? null : (repeatFrom ?? this.repeatFrom),
      repeatTo: clearRepeat ? null : (repeatTo ?? this.repeatTo),
    );
  }

  @override
  List<Object?> get props => [
    page,
    info,
    ayahs,
    surahNames,
    isBookmarked,
    favourites,
    tafsirSurah,
    tafsirAyah,
    tafsirText,
    tafsirLoading,
    tafsirError,
    repeatMode,
    repeatFrom,
    repeatTo,
  ];
}

class MushafError extends MushafState {
  const MushafError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
