import 'package:equatable/equatable.dart';

import '../../../../core/database/app_database.dart';

// معلومات سورة واحدة لقائمة الفهرس (الاسم + عدد الآيات + صفحة البداية).
class SurahInfo extends Equatable {
  const SurahInfo({
    required this.number,
    required this.name,
    required this.ayahCount,
    required this.startPage,
  });

  // رقم السورة 1..114.
  final int number;
  // اسم السورة بالعربية، مثل «البَقَرَةِ».
  final String name;
  // عدد آيات السورة.
  final int ayahCount;
  // صفحة بداية السورة — القفز إليها من الفهرس.
  final int startPage;

  factory SurahInfo.fromRow(SurahRow row) {
    return SurahInfo(
      number: row.number,
      name: row.name,
      ayahCount: row.ayahCount,
      startPage: row.startPage,
    );
  }

  @override
  List<Object?> get props => [number, name, ayahCount, startPage];
}
