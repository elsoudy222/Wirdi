// M2 tests: location fallback. Any missing or denied location
// resolves to the Cairo default coordinates, so prayer times
// are never blocked by location problems.
import 'package:flutter_test/flutter_test.dart';
import 'package:wirdi/core/constants/app_constants.dart';
import 'package:wirdi/core/location/location_service.dart';

void main() {
  group('LocationService.resolve (pure fallback logic)', () {
    test('no coordinates at all resolves to Cairo', () {
      final location = LocationService.resolve();
      expect(location.latitude, AppConstants.defaultLatitude);
      expect(location.longitude, AppConstants.defaultLongitude);
    });

    test('a missing latitude resolves to Cairo', () {
      final location = LocationService.resolve(longitude: 31.2357);
      expect(location.latitude, AppConstants.defaultLatitude);
      expect(location.longitude, AppConstants.defaultLongitude);
    });

    test('a missing longitude resolves to Cairo', () {
      final location = LocationService.resolve(latitude: 30.0444);
      expect(location.latitude, AppConstants.defaultLatitude);
      expect(location.longitude, AppConstants.defaultLongitude);
    });

    test('real coordinates pass through unchanged', () {
      final location = LocationService.resolve(
        latitude: 24.7136,
        longitude: 46.6753,
      );
      expect(location.latitude, 24.7136);
      expect(location.longitude, 46.6753);
    });

    test('the Cairo fallback matches the app constants', () {
      expect(LocationService.cairoFallback.latitude, 30.0444);
      expect(LocationService.cairoFallback.longitude, 31.2357);
    });
  });
}
