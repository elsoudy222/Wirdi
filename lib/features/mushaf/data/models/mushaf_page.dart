import 'package:equatable/equatable.dart';

import '../../../../core/database/app_database.dart';

// صفحة واحدة من المصحف المدني (604 صفحات).
class MushafPage extends Equatable {
  const MushafPage({
    required this.page,
    required this.firstSurah,
    required this.firstAyah,
    required this.lastSurah,
    required this.lastAyah,
    required this.juz,
  });

  // رقم الصفحة 1..604.
  final int page;
  // أول آية في الصفحة.
  final int firstSurah;
  final int firstAyah;
  // آخر آية في الصفحة.
  final int lastSurah;
  final int lastAyah;
  // الجزء الذي تبدأ به الصفحة.
  final int juz;

  factory MushafPage.fromRow(MushafPageRow row) {
    return MushafPage(
      page: row.page,
      firstSurah: row.firstSurah,
      firstAyah: row.firstAyah,
      lastSurah: row.lastSurah,
      lastAyah: row.lastAyah,
      juz: row.juz,
    );
  }

  @override
  List<Object?> get props => [
    page,
    firstSurah,
    firstAyah,
    lastSurah,
    lastAyah,
    juz,
  ];
}
