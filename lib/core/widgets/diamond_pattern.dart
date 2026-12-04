import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Subtle Islamic geometric diamond pattern, as on the Wirdi logo
/// background (#0C3B2E). Drawn with a CustomPainter — no image asset.
class DiamondPattern extends StatelessWidget {
  const DiamondPattern({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _DiamondPainter(), child: child);
  }
}

class _DiamondPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryLight.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    const double step = 72;
    for (double y = -step; y < size.height + step; y += step) {
      for (double x = -step; x < size.width + step; x += step) {
        final path = Path()
          ..moveTo(x + step / 2, y)
          ..lineTo(x + step, y + step / 2)
          ..lineTo(x + step / 2, y + step)
          ..lineTo(x, y + step / 2)
          ..close();
        canvas.drawPath(path, paint);
        canvas.drawCircle(Offset(x + step / 2, y + step / 2), step / 6, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
