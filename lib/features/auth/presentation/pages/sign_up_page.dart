import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/avatar_picker.dart';
import '../widgets/demo_mode_banner.dart';

/// Create-account screen (M1).
///
/// Name, email and password are required (marked *); the profile
/// photo is optional — pick one of the 5 built-in avatars or upload
/// a photo from the device. In demo mode (no Supabase project yet)
/// the account is stored on this device only.
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  int _avatarIndex = 0;
  String? _photoPath;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => _photoPath = image.path);
    }
  }

  void _submit() {
    context.read<AuthCubit>().signUp(
      name: _nameController.text,
      email: _emailController.text,
      password: _passwordController.text,
      avatarIndex: _avatarIndex,
      photoPath: _photoPath,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDemoMode = context.read<AuthCubit>().isDemoMode;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.signUpTitle)),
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
              if (isDemoMode) ...[
                const DemoModeBanner(),
                const SizedBox(height: 16),
              ],
              AvatarPicker(
                selectedAvatarIndex: _avatarIndex,
                photoPath: _photoPath,
                onAvatarSelected: (index) {
                  setState(() {
                    _avatarIndex = index;
                    _photoPath = null;
                  });
                },
                onPickPhoto: _pickPhoto,
              ),
              const SizedBox(height: 24),
              AppTextField(
                controller: _nameController,
                label: AppStrings.nameLabel,
                hint: AppStrings.nameHint,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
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
              const SizedBox(height: 8),
              Text(
                AppStrings.requiredFieldMark,
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: AppStrings.signUpTitle,
                enabled: !loading,
                onPressed: loading ? null : _submit,
              ),
              if (loading) ...[
                const SizedBox(height: 16),
                const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              ],
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppStrings.haveAccount, style: AppTextStyles.body),
                  TextButton(
                    onPressed: () => context.go(AppRouter.auth),
                    child: const Text(AppStrings.signInLink),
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
