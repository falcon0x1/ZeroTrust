import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Cyberpunk HUD Painter - JARVIS/Iron Man inspired interface
/// Features rotating rings, radar sweep, tech markings, and glitch effects
class CyberHudPainter extends CustomPainter {
  final double outerRingRotation;
  final double middleRingRotation;
  final double scannerRotation;
  final double glitchOffset;
  final bool showGlitch;
  final Color primaryColor;
  final Color secondaryColor;

  CyberHudPainter({
    required this.outerRingRotation,
    required this.middleRingRotation,
    required this.scannerRotation,
    this.glitchOffset = 0,
    this.showGlitch = false,
    this.primaryColor = AppColors.neonCyan,
    this.secondaryColor = AppColors.electricBlue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    // Apply glitch offset if active
    final glitchCenter = showGlitch
        ? Offset(center.dx + glitchOffset, center.dy + glitchOffset * 0.5)
        : center;

    // Draw layers from back to front
    _drawRadarSweep(canvas, glitchCenter, radius * 0.95);
    _drawOuterRing(canvas, glitchCenter, radius * 0.95);
    _drawMiddleRing(canvas, glitchCenter, radius * 0.80);
    _drawInnerRing(canvas, glitchCenter, radius * 0.65);
    _drawTechMarkings(canvas, glitchCenter, radius * 0.98);
    _drawCornerElements(canvas, size);
  }

  void _drawRadarSweep(Canvas canvas, Offset center, double radius) {
    final sweepPaint = Paint()
      ..shader = SweepGradient(
        center: Alignment.center,
        startAngle: scannerRotation,
        endAngle: scannerRotation + math.pi / 2,
        colors: [
          Colors.transparent,
          primaryColor.withValues(alpha: 0.3),
          primaryColor.withValues(alpha: 0.1),
          Colors.transparent,
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
        transform: GradientRotation(scannerRotation),
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius * 0.9, sweepPaint);
  }

  void _drawOuterRing(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = primaryColor.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    // Dashed circle
    const dashCount = 60;
    const dashLength = 0.06;
    const gapLength = 0.04;

    for (int i = 0; i < dashCount; i++) {
      final startAngle =
          outerRingRotation + (i * (dashLength + gapLength) * math.pi * 2);
      final sweepAngle = dashLength * math.pi * 2;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }

    // Glow effect
    final glowPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 4);

    canvas.drawCircle(center, radius, glowPaint);
  }

  void _drawMiddleRing(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = secondaryColor.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Solid ring with 4 gaps
    const gapCount = 4;
    const gapAngle = 0.15;
    const segmentAngle = (2 * math.pi - gapCount * gapAngle) / gapCount;

    for (int i = 0; i < gapCount; i++) {
      final startAngle = middleRingRotation + i * (segmentAngle + gapAngle);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        segmentAngle,
        false,
        paint,
      );
    }
  }

  void _drawInnerRing(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = primaryColor.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Thin inner ring
    canvas.drawCircle(center, radius, paint);

    // Small tick marks
    const tickCount = 12;
    for (int i = 0; i < tickCount; i++) {
      final angle = (i / tickCount) * 2 * math.pi;
      final innerPoint = Offset(
        center.dx + (radius - 5) * math.cos(angle),
        center.dy + (radius - 5) * math.sin(angle),
      );
      final outerPoint = Offset(
        center.dx + (radius + 3) * math.cos(angle),
        center.dy + (radius + 3) * math.sin(angle),
      );
      canvas.drawLine(innerPoint, outerPoint, paint);
    }
  }

  void _drawTechMarkings(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = primaryColor.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Random tech markings
    final random = math.Random(42); // Fixed seed for consistency
    for (int i = 0; i < 8; i++) {
      final angle = (i / 8) * 2 * math.pi + outerRingRotation * 0.5;
      final length = 8 + random.nextDouble() * 12;

      final startPoint = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      final endPoint = Offset(
        center.dx + (radius + length) * math.cos(angle),
        center.dy + (radius + length) * math.sin(angle),
      );

      canvas.drawLine(startPoint, endPoint, paint);

      // Small perpendicular tick
      if (i % 2 == 0) {
        final perpAngle = angle + math.pi / 2;
        final tickStart = Offset(
          endPoint.dx - 3 * math.cos(perpAngle),
          endPoint.dy - 3 * math.sin(perpAngle),
        );
        final tickEnd = Offset(
          endPoint.dx + 3 * math.cos(perpAngle),
          endPoint.dy + 3 * math.sin(perpAngle),
        );
        canvas.drawLine(tickStart, tickEnd, paint);
      }
    }
  }

  void _drawCornerElements(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = primaryColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Top-left corner bracket
    canvas.drawLine(const Offset(10, 25), const Offset(10, 10), paint);
    canvas.drawLine(const Offset(10, 10), const Offset(25, 10), paint);

    // Top-right corner bracket
    canvas.drawLine(
      Offset(size.width - 25, 10),
      Offset(size.width - 10, 10),
      paint,
    );
    canvas.drawLine(
      Offset(size.width - 10, 10),
      Offset(size.width - 10, 25),
      paint,
    );

    // Bottom-left corner bracket
    canvas.drawLine(const Offset(10, 25), const Offset(10, 10), paint);
    canvas.drawLine(
      Offset(10, size.height - 10),
      Offset(25, size.height - 10),
      paint,
    );
    canvas.drawLine(
      Offset(10, size.height - 25),
      Offset(10, size.height - 10),
      paint,
    );

    // Bottom-right corner bracket
    canvas.drawLine(
      Offset(size.width - 25, size.height - 10),
      Offset(size.width - 10, size.height - 10),
      paint,
    );
    canvas.drawLine(
      Offset(size.width - 10, size.height - 25),
      Offset(size.width - 10, size.height - 10),
      paint,
    );
  }

  @override
  bool shouldRepaint(CyberHudPainter oldDelegate) {
    return oldDelegate.outerRingRotation != outerRingRotation ||
        oldDelegate.middleRingRotation != middleRingRotation ||
        oldDelegate.scannerRotation != scannerRotation ||
        oldDelegate.showGlitch != showGlitch ||
        oldDelegate.glitchOffset != glitchOffset;
  }
}

/// Animated Cyber HUD Widget
class CyberHud extends StatefulWidget {
  final Widget child;
  final double size;
  final Color? primaryColor;
  final Color? secondaryColor;

  const CyberHud({
    super.key,
    required this.child,
    this.size = 280,
    this.primaryColor,
    this.secondaryColor,
  });

  @override
  State<CyberHud> createState() => _CyberHudState();
}

class _CyberHudState extends State<CyberHud> with TickerProviderStateMixin {
  late AnimationController _outerController;
  late AnimationController _middleController;
  late AnimationController _scannerController;
  late AnimationController _glitchController;

  double _glitchOffset = 0;
  bool _showGlitch = false;

  @override
  void initState() {
    super.initState();

    // Outer ring: slow clockwise (15 seconds per rotation)
    _outerController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();

    // Middle ring: faster counter-clockwise (8 seconds per rotation)
    _middleController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat(reverse: false);

    // Scanner: continuous fast rotation (3 seconds per rotation)
    _scannerController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    // Glitch effect: random intervals
    _glitchController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );

    _startGlitchTimer();
  }

  void _startGlitchTimer() {
    Future.delayed(
      Duration(
        milliseconds: 2000 + (math.Random().nextDouble() * 4000).toInt(),
      ),
      () {
        if (mounted) {
          _triggerGlitch();
          _startGlitchTimer();
        }
      },
    );
  }

  void _triggerGlitch() {
    setState(() {
      _showGlitch = true;
      _glitchOffset = (math.Random().nextDouble() - 0.5) * 4;
    });

    Future.delayed(const Duration(milliseconds: 80), () {
      if (mounted) {
        setState(() {
          _glitchOffset = (math.Random().nextDouble() - 0.5) * 2;
        });
      }
    });

    Future.delayed(const Duration(milliseconds: 150), () {
      if (mounted) {
        setState(() {
          _showGlitch = false;
          _glitchOffset = 0;
        });
      }
    });
  }

  @override
  void dispose() {
    _outerController.dispose();
    _middleController.dispose();
    _scannerController.dispose();
    _glitchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _outerController,
          _middleController,
          _scannerController,
        ]),
        builder: (context, child) {
          return CustomPaint(
            painter: CyberHudPainter(
              outerRingRotation: _outerController.value * 2 * math.pi,
              middleRingRotation: -_middleController.value * 2 * math.pi,
              scannerRotation: _scannerController.value * 2 * math.pi,
              glitchOffset: _glitchOffset,
              showGlitch: _showGlitch,
              primaryColor: widget.primaryColor ?? AppColors.neonCyan,
              secondaryColor: widget.secondaryColor ?? AppColors.electricBlue,
            ),
            child: Center(child: widget.child),
          );
        },
      ),
    );
  }
}
