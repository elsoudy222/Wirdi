import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

/// Shared section title, used by the home screen and feature screens.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: AppTextStyles.title)),
        trailing ?? const SizedBox.shrink(),
      ],
    );
  }
}
