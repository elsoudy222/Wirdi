// M0 smoke test: the app builds and shows the splash wordmark.
import 'package:flutter_test/flutter_test.dart';
import 'package:wirdi/app.dart';

void main() {
  testWidgets('WirdiApp builds with the splash screen', (tester) async {
    await tester.pumpWidget(const WirdiApp());
    await tester.pump();
    expect(find.text('وِرْدِي'), findsOneWidget);
    // Advance past the splash timer so the test ends cleanly;
    // the app should then be on the first onboarding page.
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(find.text('المصحف كامل، أوفلاين'), findsOneWidget);
  });
}
