import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/wirdi_logo.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/demo_mode_banner.dart';

/// Sign-in screen (M1): email + password, plus "Continue with
/// Google" and "Continue with Apple". In demo mode (no Supabase
/// project yet) sign-in is local-only — see [DemoModeBanner].
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<AuthCubit>().signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDemoMode = context.read<AuthCubit>().isDemoMode;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.signInTitle)),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            context.go(AppRouter.home);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final loading = state is AuthLoading;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Center(child: WirdiLogo(small: true)),
              const SizedBox(height: 16),
              if (isDemoMode) ...[
                const DemoModeBanner(),
                const SizedBox(height: 16),
              ],
              AppTextField(
                controller: _emailController,
                label: AppStrings.emailLabel,
                hint: AppStrings.emailHint,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _passwordController,
                label: AppStrings.passwordLabel,
                hint: AppStrings.passwordHint,
                obscureText: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: AppStrings.signInTitle,
                enabled: !loading,
                onPressed: loading ? null : _submit,
              ),
              if (loading) ...[
                const SizedBox(height: 16),
                const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  const Expanded(child: Divider(color: AppColors.disabled)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      AppStrings.orDivider,
                      style: AppTextStyles.bodyMuted,
                    ),
                  ),
                  const Expanded(child: Divider(color: AppColors.disabled)),
                ],
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: loading
                    ? null
                    : () => context.read<AuthCubit>().signInWithGoogle(),
                icon: const Icon(Icons.g_mobiledata, size: 28),
                label: const Text(AppStrings.continueWithGoogle),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: loading
                    ? null
                    : () => context.read<AuthCubit>().signInWithApple(),
                icon: const Icon(Icons.apple, size: 24),
                label: const Text(AppStrings.continueWithApple),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppStrings.noAccountYet, style: AppTextStyles.body),
                  TextButton(
                    onPressed: () => context.go(AppRouter.signUp),
                    child: const Text(AppStrings.createAccountLink),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
