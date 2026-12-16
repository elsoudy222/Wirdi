import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/supabase/supabase_service.dart';
import '../models/user_profile.dart';

/// Supabase Auth calls — data layer only, never called from a widget.
///
/// Used only when `SupabaseService.isConfigured` is true. The name
/// and avatar index are stored in the user's `user_metadata` at
/// sign-up; the photo upload to Supabase Storage comes in a later
/// stage (in M1 the photo stays a local path).
class AuthRemoteDataSource {
  AuthRemoteDataSource(this._supabase);

  final SupabaseService _supabase;

  SupabaseClient get _client => _supabase.client;

  UserProfile? getCurrentUser() {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    return _toProfile(user);
  }

  Future<UserProfile> signUp({
    required String name,
    required String email,
    required String password,
    required int avatarIndex,
  }) async {
    try {
      final response = await _client.auth.signUp(
        email: email,
        password: password,
        data: {'name': name, 'avatar_index': avatarIndex},
      );
      final user = response.user;
      if (user == null) {
        throw const AuthFailure('تعذر إنشاء الحساب — حاول مرة أخرى.');
      }
      return _toProfile(user);
    } on AuthException {
      throw const AuthFailure(
        'تعذر إنشاء الحساب — تحقق من البيانات وحاول مرة أخرى.',
      );
    }
  }

  Future<UserProfile> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw const AuthFailure('تعذر تسجيل الدخول.');
      }
      return _toProfile(user);
    } on AuthException {
      throw const AuthFailure(
        'تعذر تسجيل الدخول — تحقق من البريد وكلمة المرور.',
      );
    }
  }

  Future<UserProfile> signInWithGoogle() async {
    return _signInWithOAuth(OAuthProvider.google);
  }

  Future<UserProfile> signInWithApple() async {
    return _signInWithOAuth(OAuthProvider.apple);
  }

  Future<UserProfile> _signInWithOAuth(OAuthProvider provider) async {
    try {
      await _client.auth.signInWithOAuth(provider);
      // The OAuth flow returns through the app link; the session is
      // then available as the current user.
      final user = _client.auth.currentUser;
      if (user == null) {
        throw const AuthFailure('تعذر المتابعة بهذا الحساب.');
      }
      return _toProfile(user);
    } on AuthException {
      throw const AuthFailure('تعذر المتابعة بهذا الحساب — حاول مرة أخرى.');
    }
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  UserProfile _toProfile(User user) {
    final metadata = user.userMetadata ?? {};
    final email = user.email ?? '';
    final name = (metadata['name'] as String?)?.trim();
    final avatarIndex = metadata['avatar_index'];
    return UserProfile(
      id: user.id,
      name: name != null && name.isNotEmpty ? name : _nameFromEmail(email),
      email: email,
      avatarIndex: avatarIndex is int ? avatarIndex : 0,
      isDemo: false,
    );
  }

  String _nameFromEmail(String email) {
    final local = email.split('@').first.trim();
    return local.isEmpty ? 'مستخدم' : local;
  }
}
