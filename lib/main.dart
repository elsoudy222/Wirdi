import 'package:flutter/material.dart';

import 'app.dart';
import 'core/di/injection.dart';

/// Entry point. Only bootstraps DI, then hands over to [WirdiApp].
/// No business logic, no API calls, no Supabase access here.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDependencies();
  runApp(const WirdiApp());
}
