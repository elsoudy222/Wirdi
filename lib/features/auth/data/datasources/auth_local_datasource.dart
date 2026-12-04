import '../../../../core/database/local_db.dart';
import '../models/user_profile.dart';

/// Demo-mode auth storage (no Supabase project configured yet).
///
/// The profile is stored in SharedPreferences via [LocalDatabase];
/// nothing leaves the device. Used only when
/// `SupabaseService.isConfigured` is false.
class AuthLocalDataSource {
  AuthLocalDataSource(this._db);

  final LocalDatabase _db;

  UserProfile? getDemoUser() {
    final stored = _db.demoUser;
    if (stored == null) return null;
    return UserProfile(
      id: stored.id,
      name: stored.name,
      email: stored.email,
      avatarIndex: stored.avatarIndex,
      photoPath: stored.photoPath,
      isDemo: true,
    );
  }

  Future<UserProfile> saveDemoUser(UserProfile profile) async {
    await _db.saveDemoUser(
      id: profile.id,
      name: profile.name,
      email: profile.email,
      avatarIndex: profile.avatarIndex,
      photoPath: profile.photoPath,
    );
    return profile.copyWith(isDemo: true);
  }

  Future<void> clearDemoUser() => _db.clearDemoUser();
}
