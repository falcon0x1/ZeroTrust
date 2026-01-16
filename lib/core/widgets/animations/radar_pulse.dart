import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'dart:math' as math;

class RadarPulse extends StatefulWidget {
  final Widget child;
  final Color color;
  const RadarPulse({
    super.key,
    required this.child,
    this.color = AppColors.caution,
  });

  @override
  State<RadarPulse> createState() => _RadarPulseState();
}

class _RadarPulseState extends State<RadarPulse>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _RadarPainter(_controller.value, widget.color),
              );
            },
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _RadarPainter extends CustomPainter {
  final double value;
  final Color color;

  _RadarPainter(this.value, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 3,
    ); // Centered slightly up
    final maxRadius = math.max(size.width, size.height) * 0.8;

    final paint = Paint()
      ..color = color.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Scanning circles
    for (int i = 0; i < 3; i++) {
      final radius = (maxRadius * ((value + i * 0.33) % 1.0));
      final opacity = 1.0 - ((value + i * 0.33) % 1.0);

      paint.color = color.withValues(alpha: 0.15 * opacity);

      canvas.drawCircle(center, radius, paint);
    }

    // Rotating sweep (Scanner line)
    final sweepPaint = Paint()
      ..shader = SweepGradient(
        colors: [
          Colors.transparent,
          color.withValues(alpha: 0.3),
          Colors.transparent,
        ],
        startAngle: 0.0,
        endAngle: 0.5,
        transform: GradientRotation(value * 2 * math.pi),
      ).createShader(Rect.fromCircle(center: center, radius: maxRadius));

    canvas.drawCircle(center, maxRadius, sweepPaint);
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) => true;
}
