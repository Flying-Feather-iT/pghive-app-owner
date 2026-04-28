import 'package:flutter/material.dart';
import 'dart:math' as math;

class HoneyCombBackground extends StatelessWidget {
  final Widget? child;

  const HoneyCombBackground({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    // Subtle line color based on theme
    final lineColor = isDark
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.black.withValues(alpha: 0.05);

    return Stack(
      children: [
        // The Pattern
        Positioned.fill(
          child: CustomPaint(
            painter: HoneyCombPainter(
              lineColor: lineColor,
              radius: 30, // Adjust for density
              strokeWidth: 0.5,
            ),
          ),
        ),
        // The Content
        if (child != null) child!,
      ],
    );
  }
}

class HoneyCombPainter extends CustomPainter {
  final Color lineColor;
  final double radius;
  final double strokeWidth;

  HoneyCombPainter({
    required this.lineColor,
    required this.radius,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final double w = math.sqrt(3) * radius;
    final double horizontalSpacing = w;
    final double verticalSpacing = 1.5 * radius;

    int rows = (size.height / verticalSpacing).ceil() + 1;
    int cols = (size.width / horizontalSpacing).ceil() + 1;

    for (int row = 0; row < rows; row++) {
      double y = row * verticalSpacing;
      double xOffset = (row % 2 == 0) ? 0 : horizontalSpacing / 2;

      for (int col = 0; col < cols; col++) {
        double x = col * horizontalSpacing + xOffset;
        _drawHexagon(canvas, paint, Offset(x, y), radius);
      }
    }
  }

  void _drawHexagon(Canvas canvas, Paint paint, Offset center, double radius) {
    final path = Path();
    for (int i = 0; i < 6; i++) {
      double angle = (i * 60 + 30) * math.pi / 180;
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
