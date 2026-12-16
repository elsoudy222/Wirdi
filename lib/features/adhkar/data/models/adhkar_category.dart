import 'package:equatable/equatable.dart';

/// ذكر واحد: النص، وعدد مرات تكراره، ومصدره.
class Dhikr extends Equatable {
  const Dhikr({required this.text, required this.count, required this.source});

  final String text;

  /// عدد مرات التكرار المطلوبة (1 على الأقل).
  final int count;
  final String source;

  factory Dhikr.fromJson(Map<String, dynamic> json) {
    return Dhikr(
      text: json['text'] as String,
      count: (json['count'] as int?) ?? 1,
      source: (json['source'] as String?) ?? '',
    );
  }

  @override
  List<Object?> get props => [text, count, source];
}

/// باب أذكار (مثل أذكار الصباح، أو باب من أبواب حصن المسلم).
class AdhkarCategory extends Equatable {
  const AdhkarCategory({
    required this.id,
    required this.title,
    required this.icon,
    required this.featured,
    required this.items,
  });

  /// مفتاح ثابت: 'morning' للأبواب المختارة، 'hisn-27' لأبواب الحصن.
  final String id;
  final String title;

  /// اسم أيقونة Material (يُحوَّل لأيقونة في طبقة العرض).
  final String icon;

  /// باب مختار يظهر في الأعلى (الصباح، المساء، بعد الصلاة...).
  final bool featured;
  final List<Dhikr> items;

  factory AdhkarCategory.fromJson(Map<String, dynamic> json) {
    return AdhkarCategory(
      id: json['id'] as String,
      title: json['title'] as String,
      icon: (json['icon'] as String?) ?? 'auto_stories',
      featured: (json['featured'] as bool?) ?? false,
      items: (json['items'] as List<dynamic>)
          .map((e) => Dhikr.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  List<Object?> get props => [id, title, icon, featured, items];
}
