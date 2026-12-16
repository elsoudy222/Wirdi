import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Default-avatar picker for sign-up: 5 static in-app avatars
/// (drawn/emoji-style, no binary assets) plus an optional photo
/// upload. The photo is optional — the user can sign up with an
/// avatar only.
class AvatarPicker extends StatelessWidget {
  const AvatarPicker({
    super.key,
    required this.selectedAvatarIndex,
    required this.photoPath,
    required this.onAvatarSelected,
    required this.onPickPhoto,
  });

  /// The 5 built-in avatar symbols, in the same order as
  /// [AppColors.avatarBackgrounds].
  static const List<String> avatarSymbols = ['🌙', '⭐', '🕌', '📖', '🕋'];

  final int selectedAvatarIndex;
  final String? photoPath;
  final ValueChanged<int> onAvatarSelected;
  final VoidCallback onPickPhoto;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.chooseAvatar, style: AppTextStyles.title),
        const SizedBox(height: 4),
        Text(AppStrings.photoOptional, style: AppTextStyles.bodyMuted),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Uploaded photo preview (or the upload button).
            GestureDetector(
              onTap: onPickPhoto,
              child: photoPath == null
                  ? _UploadCircle(onPickPhoto: onPickPhoto)
                  : _PhotoCircle(photoPath: photoPath!),
            ),
            const SizedBox(width: 16),
            // The 5 static avatars.
            ...List.generate(AppConstants.defaultAvatarCount, (index) {
              final selected =
                  photoPath == null && selectedAvatarIndex == index;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () => onAvatarSelected(index),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.avatarBackgrounds[index],
                      border: selected
                          ? Border.all(color: AppColors.gold, width: 3)
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      avatarSymbols[index],
                      style: const TextStyle(fontSize: 26),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
        if (photoPath != null) ...[
          const SizedBox(height: 8),
          Center(
            child: TextButton(
              onPressed: onPickPhoto,
              child: const Text(AppStrings.changePhoto),
            ),
          ),
        ],
      ],
    );
  }
}

class _UploadCircle extends StatelessWidget {
  const _UploadCircle({required this.onPickPhoto});

  final VoidCallback onPickPhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkSurfaceLight
            : AppColors.cream,
        border: Border.all(color: AppColors.disabled, width: 2),
      ),
      child: IconButton(
        onPressed: onPickPhoto,
        icon: const Icon(Icons.add_a_photo, color: AppColors.primary),
        tooltip: AppStrings.uploadPhoto,
      ),
    );
  }
}

class _PhotoCircle extends StatelessWidget {
  const _PhotoCircle({required this.photoPath});

  final String photoPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.gold, width: 3),
        image: DecorationImage(
          image: FileImage(File(photoPath)),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
