import 'package:equatable/equatable.dart';

import '../../../../core/database/app_database.dart'
    hide WirdProgress, WirdSettings;
import 'wird_settings.dart';

// تقدّم ورد يوم واحد (صف في جدول wird_progress).
//
// القاعدة الصارمة: الورد يُحتسب مكتملًا فقط بشرطين معًا —
// 1) وصول القارئ لآخر آية في الورد (يُحفظ تلقائيًا أثناء القراءة)،
// 2) ضغطه «أتممت القراءة». لا يكفي أحدهما وحده.
class WirdProgress extends Equatable {
  const WirdProgress({
    required this.day,
    required this.fromPage,
    required this.toPage,
    required this.lastPageReached,
    required this.lastSurah,
    required this.lastAyah,
    required this.completed,
    this.completedAt,
  });

  // اليوم بصيغة 'YYYY-MM-DD'.
  final String day;
  // نطاق ورد اليوم (صفحات).
  final int fromPage;
  final int toPage;
  // آخر موضع وصل إليه القارئ.
  final int lastPageReached;
  final int lastSurah;
  final int lastAyah;
  // هل ضغط «أتممت القراءة» بعد الوصول للنهاية؟
  final bool completed;
  final DateTime? completedAt;

  // هل وصل القارئ لآخر آية في الورد؟ (شرط الإتمام الأول)
  // المقارنة بترتيب المصحف الكلي: سورة ثم آية.
  bool hasReachedEnd(int endSurah, int endAyah) {
    if (lastSurah > endSurah) return true;
    if (lastSurah == endSurah && lastAyah >= endAyah) return true;
    return false;
  }

  // نسبة تقدّم اليوم داخل نطاق الورد (0..1).
  double get progressFraction {
    if (toPage <= fromPage) return completed ? 1 : 0;
    final reached = lastPageReached.clamp(fromPage, toPage);
    return (reached - fromPage + 1) / (toPage - fromPage + 1);
  }

  factory WirdProgress.fromRow(WirdProgressRow row) {
    return WirdProgress(
      day: row.day,
      fromPage: row.fromPage,
      toPage: row.toPage,
      lastPageReached: row.lastPageReached,
      lastSurah: row.lastSurah,
      lastAyah: row.lastAyah,
      completed: row.completed,
      completedAt: row.completedAt,
    );
  }

  WirdProgress copyWith({
    int? lastPageReached,
    int? lastSurah,
    int? lastAyah,
    bool? completed,
    DateTime? completedAt,
  }) {
    return WirdProgress(
      day: day,
      fromPage: fromPage,
      toPage: toPage,
      lastPageReached: lastPageReached ?? this.lastPageReached,
      lastSurah: lastSurah ?? this.lastSurah,
      lastAyah: lastAyah ?? this.lastAyah,
      completed: completed ?? this.completed,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  List<Object?> get props => [
    day,
    fromPage,
    toPage,
    lastPageReached,
    lastSurah,
    lastAyah,
    completed,
    completedAt,
  ];
}

// ورد اليوم كاملًا كما يعرضه الـ Cubit: الإعدادات + التقدّم +
// حدود النطاق بالسور والآيات + عدّادات الختمة.
class TodayWird extends Equatable {
  const TodayWird({
    required this.settings,
    required this.progress,
    required this.fromSurah,
    required this.fromAyah,
    required this.toSurah,
    required this.toAyah,
    required this.fromSurahName,
    required this.toSurahName,
    required this.previousCompletedCount,
    required this.upcomingCount,
  });

  final WirdSettings settings;
  final WirdProgress progress;

  // أول آية في الورد وآخر آية فيه (بالسورة والآية).
  final int fromSurah;
  final int fromAyah;
  final int toSurah;
  final int toAyah;

  // اسما سورتي البداية والنهاية للعرض.
  final String fromSurahName;
  final String toSurahName;

  // عدد الأوراد المكتملة قبل اليوم.
  final int previousCompletedCount;
  // عدد الأوراد المتبقية بعد ورد اليوم حتى نهاية الختمة.
  final int upcomingCount;

  // هل وصل القارئ لنهاية ورد اليوم؟ (شرط الإتمام الأول)
  bool get hasReachedEnd => progress.hasReachedEnd(toSurah, toAyah);

  // هل يجوز تفعيل زر «أتممت القراءة»؟ الوصول للنهاية فقط؛
  // الزر نفسه يضيف الضغط (الشرط الثاني).
  bool get canComplete => hasReachedEnd && !progress.completed;

  // نسبة تقدّم الختمة كاملة حتى نهاية ورد اليوم.
  double get khatmaFraction => (progress.toPage / 604).clamp(0, 1);

  TodayWird copyWith({WirdProgress? progress}) {
    return TodayWird(
      settings: settings,
      progress: progress ?? this.progress,
      fromSurah: fromSurah,
      fromAyah: fromAyah,
      toSurah: toSurah,
      toAyah: toAyah,
      fromSurahName: fromSurahName,
      toSurahName: toSurahName,
      previousCompletedCount: previousCompletedCount,
      upcomingCount: upcomingCount,
    );
  }

  @override
  List<Object?> get props => [
    settings,
    progress,
    fromSurah,
    fromAyah,
    toSurah,
    toAyah,
    fromSurahName,
    toSurahName,
    previousCompletedCount,
    upcomingCount,
  ];
}
