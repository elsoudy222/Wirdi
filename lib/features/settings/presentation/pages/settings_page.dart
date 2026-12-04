import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';

/// Settings placeholder (M1): full settings come in a later stage.
/// Sign-out is already wired here (and in the profile screen).
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settingsTitle)),
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppStrings.signOutDone)),
            );
            context.go(AppRouter.home);
          }
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              AppStrings.placeholderNote,
              style: AppTextStyles.caption,
            ),
            const SizedBox(height: 16),
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                if (state is! AuthAuthenticated) {
                  return const SizedBox.shrink();
                }
                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.logout,
                      color: AppColors.error,
                    ),
                    title: Text(
                      AppStrings.signOut,
                      style: AppTextStyles.body,
                    ),
                    onTap: () => context.read<AuthCubit>().signOut(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
