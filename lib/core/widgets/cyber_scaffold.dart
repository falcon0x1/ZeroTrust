import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CyberScaffold extends StatefulWidget {
  final Widget body;
  final Widget? bottomNavigationBar;
  final bool enableScanLine;

  const CyberScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
    this.enableScanLine = true,
  });

  @override
  State<CyberScaffold> createState() => _CyberScaffoldState();
}

class _CyberScaffoldState extends State<CyberScaffold>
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
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background Grid
          Positioned.fill(child: CustomPaint(painter: _GridPainter())),

          // Content
          SafeArea(child: widget.body),

          // Animated Scan Line (Overlay)
          if (widget.enableScanLine)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Positioned(
                  top: MediaQuery.of(context).size.height * _controller.value,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          AppColors.neonCyan.withValues(alpha: 0.3),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.neonCyan.withValues(alpha: 0.2),
                          blurRadius: 10,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      bottomNavigationBar: widget.bottomNavigationBar,
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.neonCyan.withValues(alpha: 0.03)
      ..strokeWidth = 1;

    const gridSize = 40.0;

    // Vertical lines
    for (double x = 0; x < size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Horizontal lines
    for (double y = 0; y < size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Crosshairs in corners
    final crosshairPaint = Paint()
      ..color = AppColors.neonCyan.withValues(alpha: 0.3)
      ..strokeWidth = 2;

    _drawCrosshair(canvas, const Offset(30, 50), crosshairPaint);
    _drawCrosshair(canvas, Offset(size.width - 30, 50), crosshairPaint);
    _drawCrosshair(canvas, Offset(30, size.height - 50), crosshairPaint);
    _drawCrosshair(
      canvas,
      Offset(size.width - 30, size.height - 50),
      crosshairPaint,
    );
  }

  void _drawCrosshair(Canvas canvas, Offset center, Paint paint) {
    const double size = 10;
    canvas.drawLine(
      Offset(center.dx - size, center.dy),
      Offset(center.dx + size, center.dy),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - size),
      Offset(center.dx, center.dy + size),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
