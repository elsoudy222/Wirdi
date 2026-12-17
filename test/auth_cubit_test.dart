// M1 tests: AuthCubit validation (required fields, optional photo)
// and the demo-mode auth flow (no Supabase project configured).
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wirdi/core/database/local_db.dart';
import 'package:wirdi/core/supabase/supabase_service.dart';
import 'package:wirdi/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:wirdi/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:wirdi/features/auth/data/repositories/auth_repository.dart';
import 'package:wirdi/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:wirdi/features/auth/presentation/cubit/auth_state.dart';

void main() {
  late AuthCubit cubit;
  late AuthRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final db = LocalDatabase();
    await db.init();
    repository = AuthRepositoryImpl(
      SupabaseService(),
      AuthLocalDataSource(db),
      AuthRemoteDataSource(SupabaseService()),
    );
    // No --dart-define in tests, so the repository is in demo mode.
    expect(repository.isDemoMode, isTrue);
    cubit = AuthCubit(repository);
  });

  tearDown(() async {
    await cubit.close();
  });

  group('validation', () {
    test('empty name is rejected', () {
      expect(AuthCubit.validateName(''), isNotNull);
      expect(AuthCubit.validateName('   '), isNotNull);
      expect(AuthCubit.validateName('سعيد'), isNull);
    });

    test('empty or malformed email is rejected', () {
      expect(AuthCubit.validateEmail(''), isNotNull);
      expect(AuthCubit.validateEmail('not-an-email'), isNotNull);
      expect(AuthCubit.validateEmail('user@'), isNotNull);
      expect(AuthCubit.validateEmail('user@example.com'), isNull);
    });

    test('empty or short password is rejected', () {
      expect(AuthCubit.validatePassword(''), isNotNull);
      expect(AuthCubit.validatePassword('12345'), isNotNull);
      expect(AuthCubit.validatePassword('123456'), isNull);
    });

    test('sign-up with an empty name emits AuthError', () async {
      await cubit.signUp(
        name: '',
        email: 'user@example.com',
        password: '123456',
      );
      expect(cubit.state, isA<AuthError>());
    });

    test('sign-up with a bad email emits AuthError', () async {
      await cubit.signUp(name: 'سعيد', email: 'bad-email', password: '123456');
      expect(cubit.state, isA<AuthError>());
    });

    test('sign-up with a short password emits AuthError', () async {
      await cubit.signUp(
        name: 'سعيد',
        email: 'user@example.com',
        password: '123',
      );
      expect(cubit.state, isA<AuthError>());
    });

    test('sign-in with a bad email emits AuthError', () async {
      await cubit.signIn(email: 'bad-email', password: '123456');
      expect(cubit.state, isA<AuthError>());
    });
  });

  group('demo-mode flow (photo is optional)', () {
    test(
      'sign-up without a photo authenticates with the chosen avatar',
      () async {
        await cubit.signUp(
          name: 'سعيد',
          email: 'user@example.com',
          password: '123456',
          avatarIndex: 2,
        );
        final state = cubit.state;
        expect(state, isA<AuthAuthenticated>());
        final profile = (state as AuthAuthenticated).profile;
        expect(profile.name, 'سعيد');
        expect(profile.email, 'user@example.com');
        expect(profile.avatarIndex, 2);
        expect(profile.photoPath, isNull);
        expect(profile.isDemo, isTrue);
      },
    );

    test('sign-up with a photo path keeps it on the profile', () async {
      await cubit.signUp(
        name: 'سعيد',
        email: 'user@example.com',
        password: '123456',
        photoPath: '/tmp/photo.jpg',
      );
      final state = cubit.state as AuthAuthenticated;
      expect(state.profile.photoPath, '/tmp/photo.jpg');
    });

    test('checkSession restores the stored demo profile', () async {
      await cubit.signUp(
        name: 'سعيد',
        email: 'user@example.com',
        password: '123456',
      );
      final freshCubit = AuthCubit(repository);
      await freshCubit.checkSession();
      final state = freshCubit.state as AuthAuthenticated;
      expect(state.profile.name, 'سعيد');
      expect(state.profile.email, 'user@example.com');
      await freshCubit.close();
    });

    test('sign-in after sign-out creates a fresh demo profile', () async {
      await cubit.signUp(
        name: 'سعيد',
        email: 'user@example.com',
        password: '123456',
      );
      await cubit.signOut();
      expect(cubit.state, isA<AuthUnauthenticated>());
      // Demo mode keeps no account after sign-out, so signing in
      // again creates a local demo profile named from the email.
      await cubit.signIn(email: 'user@example.com', password: '123456');
      final state = cubit.state as AuthAuthenticated;
      expect(state.profile.name, 'user');
      expect(state.profile.isDemo, isTrue);
    });

    test('sign-out clears the session', () async {
      await cubit.signUp(
        name: 'سعيد',
        email: 'user@example.com',
        password: '123456',
      );
      await cubit.signOut();
      expect(cubit.state, isA<AuthUnauthenticated>());
    });

    test('Google sign-in in demo mode authenticates a demo profile', () async {
      await cubit.signInWithGoogle();
      final state = cubit.state as AuthAuthenticated;
      expect(state.profile.isDemo, isTrue);
      expect(state.profile.email, contains('google-demo'));
    });

    test('Apple sign-in in demo mode authenticates a demo profile', () async {
      await cubit.signInWithApple();
      final state = cubit.state as AuthAuthenticated;
      expect(state.profile.isDemo, isTrue);
      expect(state.profile.email, contains('apple-demo'));
    });
  });
}
