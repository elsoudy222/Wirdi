import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

// إشعارات مواقيت الصلاة.
//
// تُجدول مرة عند تحميل مواقيت اليوم: إشعار عند كل صلاة من الصلوات
// الخمس + تذكير قبل الفجر بـ 15 دقيقة. كل العمليات هنا «ابتلع
// الخطأ»: فشل الإشعارات (إذن مرفوض، منصة غير مدعومة، الاختبارات)
// لا يرمي استثناءً أبدًا ولا يعطل تحميل المواقيت.
//
// ملاحظة: التنبيهات اليومية الكاملة (كل يوم تلقائيًا) تأتي في مرحلة
// لاحقة مع إعادة الجدولة عند الإقلاع؛ هنا نجدول مواقيت اليوم فقط.
class PrayerNotifications {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  // تهيئة المكوّن + المنطقة الزمنية المحلية + طلب الإذن.
  // تُستدعى تلقائيًا قبل أول جدولة، ويمكن استدعاؤها مبكرًا.
  Future<void> init() async {
    if (_initialized) return;
    try {
      tz.initializeTimeZones();
      try {
        final timeZoneName = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(timeZoneName));
      } catch (_) {
        // إن تعذّر تحديد المنطقة الزمنية نستخدم الافتراضية.
      }
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );
      await _plugin.initialize(
        const InitializationSettings(
          android: androidSettings,
          iOS: iosSettings,
        ),
      );
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
      await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: true, sound: true);
      _initialized = true;
    } catch (_) {
      // فشل التهيئة = لا إشعارات، والتطبيق يكمل عمله عادي.
      _initialized = false;
    }
  }

  // يجدول إشعارًا لكل صلاة في [prayers] (خمسة عناصر: الاسم والوقت)
  // + تذكير قبل الفجر بـ 15 دقيقة. الإشعارات القديمة تُلغى أولًا
  // حتى لا تتراكم إشعارات الأيام السابقة.
  Future<void> scheduleForDay(
    List<({String label, DateTime time})> prayers, {
    required DateTime fajr,
  }) async {
    try {
      await init();
      if (!_initialized) return;
      await _plugin.cancelAll();

      const androidDetails = AndroidNotificationDetails(
        'wirdi_prayer',
        'مواقيت الصلاة',
        channelDescription: 'تنبيهات مواقيت الصلاة وتذكير الفجر',
        importance: Importance.high,
        priority: Priority.high,
      );
      const details = NotificationDetails(
        android: androidDetails,
        iOS: DarwinNotificationDetails(),
      );

      var id = 0;
      for (final prayer in prayers) {
        id++;
        await _schedule(id, prayer.label, prayer.time, details);
      }
      // تذكير قبل الفجر بربع ساعة.
      await _schedule(
        99,
        'تذكير الفجر',
        fajr.subtract(const Duration(minutes: 15)),
        details,
        body: 'صلاة الفجر بعد 15 دقيقة',
      );
    } catch (_) {
      // الإشعارات فشلت — لا نعطل شيئًا آخر.
    }
  }

  Future<void> _schedule(
    int id,
    String label,
    DateTime time,
    NotificationDetails details, {
    String? body,
  }) async {
    final scheduled = tz.TZDateTime.from(time, tz.local);
    if (scheduled.isBefore(tz.TZDateTime.now(tz.local))) return;
    await _plugin.zonedSchedule(
      id,
      'حان وقت صلاة $label',
      body ?? 'حان الآن وقت صلاة $label — تقبّل الله.',
      scheduled,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}
