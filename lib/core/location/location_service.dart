import 'package:geolocator/geolocator.dart';

import '../constants/app_constants.dart';

// خدمة الموقع الحقيقي (GPS) لمواقيت الصلاة.
//
// القاعدة الذهبية هنا: الموقع ميزة تحسينية، لا عائق.
// أي فشل — خدمة الموقع مغلقة، الإذن مرفوض نهائيًا، لا إشارة GPS،
// خطأ في المنصة — يرجع إحداثيات القاهرة الافتراضية، ولا يرمي
// استثناءً أبدًا، حتى لا يتعطل التطبيق أو تتوقف مواقيت الصلاة.
class LocationService {
  // إحداثيات القاهرة الافتراضية من AppConstants.
  static const ({double latitude, double longitude}) cairoFallback = (
    latitude: AppConstants.defaultLatitude,
    longitude: AppConstants.defaultLongitude,
  );

  // دالة نقية (pure) يسهل اختبارها: أي إحداثيات ناقصة أو مرفوضة
  // تتحول إلى القاهرة. تُستخدم في الاختبارات وفي أي منطق يحتاج
  // «الإحداثيات الفعالة» دون لمس الـ GPS.
  static ({double latitude, double longitude}) resolve({
    double? latitude,
    double? longitude,
  }) {
    if (latitude == null || longitude == null) return cairoFallback;
    return (latitude: latitude, longitude: longitude);
  }

  // يطلب الإذن عند الحاجة، ثم يرجع موقع الجهاز الحالي.
  // يرجع القاهرة عند أي مشكلة، دون رمي استثناء.
  Future<({double latitude, double longitude})> getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return cairoFallback;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return cairoFallback;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: const Duration(seconds: 10),
        ),
      );
      return resolve(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } catch (_) {
      // أي خطأ (منصة غير مدعومة، مهلة، غيره) → القاهرة.
      return cairoFallback;
    }
  }
}
