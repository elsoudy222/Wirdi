import 'package:equatable/equatable.dart';

import '../../../../core/utils/date_utils.dart';

/// اختيار حتمي حسب التاريخ: نفس العنصر طوال اليوم، ويتبدل
/// كل يوم. [offset] يفصل بين البطاقات حتى لا تتزامن دوراتها.
int dailyIndex(DateTime date, int length, {int offset = 0}) {
  if (length <= 0) return 0;
  return (AppDateUtils.daysSinceEpoch(date) + offset) % length;
}

/// آية اليوم / رسالة من القرآن (نص الآية + مرجعها).
class DailyVerse extends Equatable {
  const DailyVerse({
    required this.text,
    required this.surah,
    required this.ayah,
    required this.reference,
    this.reflection,
  });

  final String text;
  final int surah;
  final int ayah;
  final String reference;

  /// تدبر قصير (لرسالة القرآن فقط).
  final String? reflection;

  factory DailyVerse.fromJson(Map<String, dynamic> json) {
    return DailyVerse(
      text: json['text'] as String,
      surah: json['surah'] as int,
      ayah: json['ayah'] as int,
      reference: json['reference'] as String,
      reflection: json['reflection'] as String?,
    );
  }

  @override
  List<Object?> get props => [text, surah, ayah, reference, reflection];
}

/// حديث اليوم أو دعاء اليوم (نص + مصدر).
class DailyText extends Equatable {
  const DailyText({required this.text, required this.source});

  final String text;
  final String source;

  factory DailyText.fromJson(Map<String, dynamic> json) {
    return DailyText(
      text: json['text'] as String,
      source: json['source'] as String,
    );
  }

  @override
  List<Object?> get props => [text, source];
}
