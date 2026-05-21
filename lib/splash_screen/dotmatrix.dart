import 'dart:math';
import 'package:flutter/material.dart';

class DotMatrix extends StatefulWidget {
  const DotMatrix({super.key});

  @override
  State<DotMatrix> createState() => _DotMatrixState();
}

class _DotMatrixState extends State<DotMatrix>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) => CustomPaint(
        painter: _DotMatrixPainter(t: _controller.value),
      ),
    );
  }
}

class _DotMatrixPainter extends CustomPainter {
  final double t;

  _DotMatrixPainter({required this.t});

  static const int rows = 6;
  static const int cols = 7;

  static const Color blue = Color(0xFF1F9BFF);
  static const Color pink = Color(0xFFFF2D8D);

  static const Set<(int, int)> pinkDots = {
    (1, 2), (2, 0), (2, 3), (3, 1), (3, 4), (4, 2),
    (1, 5), (2, 6), (4, 5), (5, 3), (0, 4), (4, 0),
  };

  @override
  void paint(Canvas canvas, Size size) {
    const double dotRadius = 3.4;
    const double gap = 14.0;

    final double totalW = (cols - 1) * gap;
    final double totalH = (rows - 1) * gap;

    final double startX = (size.width - totalW) / 2;
    final double startY = (size.height - totalH) / 2;

    final paint = Paint()..isAntiAlias = true;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final double x = startX + c * gap;
        final double y = startY + r * gap;

        final bool isPink = pinkDots.contains((r, c));
        final Color baseColor = isPink ? pink : blue;

        final double phase = r * 0.18 + c * 0.12;
        final double wave = sin(2 * pi * (t + phase));
        // alpha range: 120..200
        final int alpha = (120 + (80 * (wave + 1.0) / 2.0)).round().clamp(0, 255);

        paint.color = baseColor.withAlpha(alpha);
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotMatrixPainter old) => old.t != t;
}