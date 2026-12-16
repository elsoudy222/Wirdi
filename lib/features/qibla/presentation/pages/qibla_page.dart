import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Qibla placeholder screen (M1).
///
/// Compass UI only — a static compass rose. The real bearing from
/// the device location (and a live compass needle) comes in a later
/// stage; no direction shown here is real.
class QiblaPage extends StatelessWidget {
  const QiblaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.qiblaTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 24),
          Center(
            child: SizedBox(
              width: 240,
              height: 240,
              child: CustomPaint(
                painter: _CompassRosePainter(
                  isDark: Theme.of(context).brightness == Brightness.dark,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            AppStrings.qiblaComingSoon,
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}

/// Static compass rose: outer ring, cardinal points (N/E/S/W in
/// Arabic) and a fixed needle. Placeholder only — it does not point
/// at the Qibla.
class _CompassRosePainter extends CustomPainter {
  _CompassRosePainter({required this.isDark});

  final bool isDark;

  Color get _ink => isDark ? AppColors.goldLight : AppColors.primary;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final ringPaint = Paint()
      ..color = _ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(center, radius - 2, ringPaint);

    final needlePaint = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.fill;
    final needle = Path()
      ..moveTo(center.dx, center.dy - radius + 16)
      ..lineTo(center.dx - 12, center.dy)
      ..lineTo(center.dx + 12, center.dy)
      ..close();
    canvas.drawPath(needle, needlePaint);

    final dotPaint = Paint()..color = _ink;
    canvas.drawCircle(center, 6, dotPaint);

    final labels = {
      'ش': Offset(center.dx, 12),
      'ج': Offset(center.dx, size.height - 28),
      'ق': Offset(12, center.dy - 8),
      'غ': Offset(size.width - 28, center.dy - 8),
    };
    for (final entry in labels.entries) {
      final painter = TextPainter(
        text: TextSpan(
          text: entry.key,
          style: AppTextStyles.title.copyWith(color: _ink),
        ),
        textDirection: TextDirection.rtl,
      )..layout();
      painter.paint(
        canvas,
        entry.value - Offset(painter.width / 2, painter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CompassRosePainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
