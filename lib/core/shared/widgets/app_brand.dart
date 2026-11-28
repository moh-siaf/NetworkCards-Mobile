import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class AppBrand extends StatelessWidget {
  const AppBrand({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: compact ? 24 : 30,
      height: compact ? 24 : 30,
      child: CustomPaint(
        painter: _WifiLogo(
          isDark ? AppColors.iconDark : AppColors.iconLight,
        ),
      ),
    );
  }
}

class _WifiLogo extends CustomPainter {
  const _WifiLogo(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.075
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height * 0.82);

    // إشارة Wi-Fi الخارجية
    canvas.drawArc(
      Rect.fromCenter(
        center: center,
        width: size.width * 1.65,
        height: size.height * 1.65,
      ),
      -2.35,
      1.56,
      false,
      paint,
    );

    // إشارة Wi-Fi الوسطى
    canvas.drawArc(
      Rect.fromCenter(
        center: center,
        width: size.width * 1.12,
        height: size.height * 1.12,
      ),
      -2.35,
      1.56,
      false,
      paint,
    );

    // إشارة Wi-Fi الداخلية
    canvas.drawArc(
      Rect.fromCenter(
        center: center,
        width: size.width * 0.58,
        height: size.height * 0.58,
      ),
      -2.35,
      1.56,
      false,
      paint,
    );

    // النقطة
    canvas.drawCircle(
      center,
      size.width * 0.09,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _WifiLogo oldDelegate) =>
      oldDelegate.color != color;
}