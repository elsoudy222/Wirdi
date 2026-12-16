import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/error/failure.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_state.dart';

/// Auth Cubit. Owns form validation and maps repository failures to
/// user-facing [AuthError] states. Widgets only call these methods
/// and react to the state.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthInitial());

  final AuthRepository _repository;

  /// True while no Supabase project is configured (demo mode).
  bool get isDemoMode => _repository.isDemoMode;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// Validation helpers (pure, unit-tested). Return the error message
  /// or null when the value is valid. The photo is optional, so it
  /// has no validator.
  static String? validateName(String name) {
    if (name.trim().isEmpty) return AppStrings.authErrorNameRequired;
    return null;
  }

  static String? validateEmail(String email) {
    final value = email.trim();
    if (value.isEmpty) return AppStrings.authErrorEmailRequired;
    if (!_emailPattern.hasMatch(value)) {
      return AppStrings.authErrorEmailInvalid;
    }
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) return AppStrings.authErrorPasswordRequired;
    if (password.length < AppConstants.minPasswordLength) {
      return AppStrings.authErrorPasswordShort;
    }
    return null;
  }

  Future<void> checkSession() async {
    final profile = await _repository.getCurrentUser();
    if (profile == null) {
      emit(const AuthUnauthenticated());
    } else {
      emit(AuthAuthenticated(profile));
    }
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    int avatarIndex = 0,
    String? photoPath,
  }) async {
    final error =
        validateName(name) ??
        validateEmail(email) ??
        validatePassword(password);
    if (error != null) {
      emit(AuthError(error));
      return;
    }
    emit(const AuthLoading());
    try {
      final profile = await _repository.signUp(
        name: name.trim(),
        email: email.trim(),
        password: password,
        avatarIndex: avatarIndex,
        photoPath: photoPath,
      );
      emit(AuthAuthenticated(profile));
    } on Failure catch (failure) {
      emit(AuthError(failure.message));
    } catch (_) {
      emit(const AuthError(AppStrings.authErrorSignUpFailed));
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    final error = validateEmail(email) ?? validatePassword(password);
    if (error != null) {
      emit(AuthError(error));
      return;
    }
    emit(const AuthLoading());
    try {
      final profile = await _repository.signIn(
        email: email.trim(),
        password: password,
      );
      emit(AuthAuthenticated(profile));
    } on Failure catch (failure) {
      emit(AuthError(failure.message));
    } catch (_) {
      emit(const AuthError(AppStrings.authErrorSignInFailed));
    }
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthLoading());
    try {
      final profile = await _repository.signInWithGoogle();
      emit(AuthAuthenticated(profile));
    } on Failure catch (failure) {
      emit(AuthError(failure.message));
    } catch (_) {
      emit(const AuthError(AppStrings.authErrorSocialFailed));
    }
  }

  Future<void> signInWithApple() async {
    emit(const AuthLoading());
    try {
      final profile = await _repository.signInWithApple();
      emit(AuthAuthenticated(profile));
    } on Failure catch (failure) {
      emit(AuthError(failure.message));
    } catch (_) {
      emit(const AuthError(AppStrings.authErrorSocialFailed));
    }
  }

  Future<void> signOut() async {
    emit(const AuthLoading());
    try {
      await _repository.signOut();
      emit(const AuthUnauthenticated());
    } on Failure catch (failure) {
      emit(AuthError(failure.message));
    } catch (_) {
      emit(const AuthUnauthenticated());
    }
  }
}
