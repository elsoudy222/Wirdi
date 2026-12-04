import 'package:equatable/equatable.dart';

// نمط الورد اليومي: كيف يقيس المستخدم ورده؟
// - pages: عدد صفحات مباشرة.
// - ahzab: الحزب ≈ 10 صفحات (60 حزبًا في المصحف كله).
// - ajzaa: الجزء = 20 صفحة.
enum WirdMode { pages, ahzab, ajzaa }

extension WirdModeMath on WirdMode {
  // كم صفحة يعادل وحدة واحدة من هذا النمط؟
  int get pagesPerUnit {
    return switch (this) {
      WirdMode.pages => 1,
      WirdMode.ahzab => 10,
      WirdMode.ajzaa => 20,
    };
  }

  // اسم النمط بالعربية للعرض.
  String get arabicName {
    return switch (this) {
      WirdMode.pages => 'صفحات',
      WirdMode.ahzab => 'أحزاب',
      WirdMode.ajzaa => 'أجزاء',
    };
  }

  static WirdMode fromString(String value) {
    return switch (value) {
      'ahzab' => WirdMode.ahzab,
      'ajzaa' => WirdMode.ajzaa,
      _ => WirdMode.pages,
    };
  }

  String get storageValue => name;
}

// إعدادات الورد اليومي (صف واحد في قاعدة البيانات).
//
// رياضيات الختمة:
// - صفحات الورد = amount × pagesPerUnit.
// - أيام الختمة = ceil(604 / صفحات الورد).
// مثال: 20 صفحة/يوم → 604/20 = 30.2 → 31 يومًا للختمة.
class WirdSettings extends Equatable {
  const WirdSettings({
    this.mode = WirdMode.pages,
    this.amount = 20,
    this.startPage = 1,
  });

  final WirdMode mode;
  // الكمية: صفحات أو أحزاب أو أجزاء في اليوم (حسب النمط).
  final int amount;
  // صفحة بداية الختمة.
  final int startPage;

  // كم صفحة يقرأ المستخدم في اليوم الواحد؟
  int get pagesPerWird => amount * mode.pagesPerUnit;

  // كم يومًا تحتاج الختمة الكاملة (604 صفحات) بهذا الورد؟
  int get khatmaDays => (604 / pagesPerWird).ceil();

  WirdSettings copyWith({WirdMode? mode, int? amount, int? startPage}) {
    return WirdSettings(
      mode: mode ?? this.mode,
      amount: amount ?? this.amount,
      startPage: startPage ?? this.startPage,
    );
  }

  @override
  List<Object?> get props => [mode, amount, startPage];
}
