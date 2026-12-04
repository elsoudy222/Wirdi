import '../../../../core/supabase/supabase_service.dart';
import '../models/user_profile.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

/// Auth repository. The Cubit calls this directly — no UseCase layer.
///
/// Routing rule: when a Supabase project is configured
/// (`--dart-define=SUPABASE_URL` / `SUPABASE_ANON_KEY`) every call
/// goes to Supabase Auth; otherwise the app runs in demo mode and
/// every call is local-only (profile stored on the device, no server
/// to verify passwords against — any valid email signs in locally).
abstract class AuthRepository {
  /// True while no Supabase project is configured: auth is local
  /// demo mode only. Pages use this to show the demo banner.
  bool get isDemoMode;

  Future<UserProfile?> getCurrentUser();
  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
    required int avatarIndex,
    String? photoPath,
  });
  Future<UserProfile> signIn({required String email, required String password});
  Future<UserProfile> signInWithGoogle();
  Future<UserProfile> signInWithApple();
  Future<void> signOut();
}

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._supabase, this._local, this._remote);

  final SupabaseService _supabase;
  final AuthLocalDataSource _local;
  final AuthRemoteDataSource _remote;

  bool get _useRemote => _supabase.isConfigured;

  @override
  bool get isDemoMode => !_useRemote;

  @override
  Future<UserProfile?> getCurrentUser() async {
    if (_useRemote) return _remote.getCurrentUser();
    return _local.getDemoUser();
  }

  @override
  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
    required int avatarIndex,
    String? photoPath,
  }) async {
    if (_useRemote) {
      final profile = await _remote.signUp(
        name: name,
        email: email,
        password: password,
        avatarIndex: avatarIndex,
      );
      // Photo stays local in M1; cloud upload comes in a later stage.
      return profile.copyWith(photoPath: photoPath);
    }
    final profile = UserProfile(
      id: 'demo-${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      avatarIndex: avatarIndex,
      photoPath: photoPath,
      isDemo: true,
    );
    return _local.saveDemoUser(profile);
  }

  @override
  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    if (_useRemote) return _remote.signIn(email: email, password: password);
    // Demo mode: no server to verify the password against. A stored
    // demo profile with the same email signs back in; otherwise a
    // local demo profile is created from the email.
    final stored = _local.getDemoUser();
    if (stored != null && stored.email.toLowerCase() == email.toLowerCase()) {
      return stored;
    }
    final profile = UserProfile(
      id: 'demo-${DateTime.now().millisecondsSinceEpoch}',
      name: _nameFromEmail(email),
      email: email,
      isDemo: true,
    );
    return _local.saveDemoUser(profile);
  }

  @override
  Future<UserProfile> signInWithGoogle() async {
    if (_useRemote) return _remote.signInWithGoogle();
    return _local.saveDemoUser(
      const UserProfile(
        id: 'demo-google',
        name: 'مستخدم Google',
        email: 'google-demo@wirdi.local',
        isDemo: true,
      ),
    );
  }

  @override
  Future<UserProfile> signInWithApple() async {
    if (_useRemote) return _remote.signInWithApple();
    return _local.saveDemoUser(
      const UserProfile(
        id: 'demo-apple',
        name: 'مستخدم Apple',
        email: 'apple-demo@wirdi.local',
        isDemo: true,
      ),
    );
  }

  @override
  Future<void> signOut() async {
    if (_useRemote) {
      await _remote.signOut();
      return;
    }
    await _local.clearDemoUser();
  }

  String _nameFromEmail(String email) {
    final local = email.split('@').first.trim();
    return local.isEmpty ? 'مستخدم' : local;
  }
}
