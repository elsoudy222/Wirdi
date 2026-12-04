import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

/// The Wirdi wordmark, recreated in text (Amiri style) — not the
/// binary logo image. The approved logo file (v6) is the app icon
/// and the reference for this wordmark; see assets/images/README.md.
/// The binary file must be added by the user via the GitHub web UI
/// or git, it is not committed by the snapshot push.
class WirdiLogo extends StatelessWidget {
  const WirdiLogo({super.key, this.small = false});

  final bool small;

  @override
  Widget build(BuildContext context) {
    return Text(
      'وِرْدِي',
      textAlign: TextAlign.center,
      style: small ? AppTextStyles.logoSmall : AppTextStyles.logo,
    );
  }
}
