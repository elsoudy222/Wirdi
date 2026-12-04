import 'package:equatable/equatable.dart';

import '../../../../core/database/app_database.dart';

// آية واحدة من القرآن (موديل العرض).
//
// الفكرة: هذا الموديل «نظيف» لا يعرف شيئًا عن Drift أو JSON؛
// الـ datasource هو من يحوّل صف Drift (AyahRow) أو عنصر JSON
// إلى هذا الموديل، فتبقى الشاشات والـ Cubit معزولة عن مصدر البيانات.
class Ayah extends Equatable {
  const Ayah({
    required this.surah,
    required this.number,
    required this.page,
    required this.juz,
    required this.text,
  });

  // رقم السورة 1..114.
  final int surah;
  // رقم الآية داخل السورة.
  final int number;
  // رقم الصفحة في المصحف 1..604.
  final int page;
  // رقم الجزء 1..30.
  final int juz;
  // نص الآية العثماني كما هو.
  final String text;

  // مفتاح فريد للآية، مثل «2:255» — يُستخدم في المفضلة والتكرار.
  String get key => '$surah:$number';

  factory Ayah.fromRow(AyahRow row) {
    return Ayah(
      surah: row.surah,
      number: row.ayah,
      page: row.page,
      juz: row.juz,
      text: row.ayahText,
    );
  }

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      surah: json['surah'] as int,
      number: json['number'] as int,
      page: json['page'] as int,
      juz: json['juz'] as int,
      text: json['text'] as String,
    );
  }

  @override
  List<Object?> get props => [surah, number, page, juz, text];
}
