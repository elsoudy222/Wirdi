import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase access — data layer only, never called from a widget.
///
/// Credentials come ONLY from --dart-define at runtime:
///   flutter run --dart-define=SUPABASE_URL=... \
///               --dart-define=SUPABASE_ANON_KEY=...
/// No URL or key is ever committed to the repo.
/// When unconfigured, the app runs in demo mode: everything local
/// works offline, and cloud features (profile sync, leaderboard,
/// Halaqat realtime) are disabled until Supabase is configured.
class SupabaseService {
  static const String _url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '',
  );
  static const String _anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: '',
  );

  bool get isConfigured => _url.isNotEmpty && _anonKey.isNotEmpty;

  bool _initialized = false;

  Future<void> init() async {
    if (!isConfigured || _initialized) return;
    await Supabase.initialize(url: _url, publishableKey: _anonKey);
    _initialized = true;
  }

  SupabaseClient get client => Supabase.instance.client;
}
