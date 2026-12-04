import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../auth/presentation/widgets/avatar_picker.dart';

/// Profile placeholder (M1): shows the signed-in user and sign-out.
/// Streak and stats come in M5.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profileTitle)),
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppStrings.signOutDone)),
            );
            context.go(AppRouter.home);
          } else if (state is AuthError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final profile = state is AuthAuthenticated ? state.profile : null;
          if (profile == null) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppStrings.notSignedIn, style: AppTextStyles.title),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: AppStrings.signInTitle,
                    onPressed: () => context.go(AppRouter.auth),
                  ),
                ],
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: profile.photoPath != null
                    ? Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.gold,
                            width: 3,
                          ),
                          image: DecorationImage(
                            image: FileImage(File(profile.photoPath!)),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                    : Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.avatarBackgrounds[
                              profile.avatarIndex %
                                  AppColors.avatarBackgrounds.length],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          AvatarPicker.avatarSymbols[profile.avatarIndex %
                              AvatarPicker.avatarSymbols.length],
                          style: const TextStyle(fontSize: 48),
                        ),
                      ),
              ),
              const SizedBox(height: 16),
              Text(
                profile.name,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline,
              ),
              const SizedBox(height: 4),
              Text(
                profile.email,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMuted,
              ),
              if (profile.isDemo) ...[
                const SizedBox(height: 8),
                Text(
                  AppStrings.demoUserNote,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.caption,
                ),
              ],
              const SizedBox(height: 32),
              PrimaryButton(
                label: AppStrings.signOut,
                onPressed: () => context.read<AuthCubit>().signOut(),
              ),
            ],
          );
        },
      ),
    );
  }
}
