import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class TechFrame extends StatelessWidget {
  final Widget child;
  final double cornerSize;
  final Color borderColor;
  final Color backgroundColor;
  final EdgeInsets padding;
  final EdgeInsets margin;

  const TechFrame({
    super.key,
    required this.child,
    this.cornerSize = 20.0,
    this.borderColor = AppColors.neonCyan,
    this.backgroundColor = Colors.transparent, // Default to transparent/surface
    this.padding = const EdgeInsets.all(20.0),
    this.margin = const EdgeInsets.only(bottom: 16.0),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: CustomPaint(
        painter: _TechBorderPainter(
          cornerSize: cornerSize,
          borderColor: borderColor,
        ),
        child: ClipPath(
          clipper: _TechClipper(cornerSize: cornerSize),
          child: Container(
            color: backgroundColor == Colors.transparent
                ? borderColor.withValues(alpha: 0.05)
                : backgroundColor,
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

class _TechBorderPainter extends CustomPainter {
  final double cornerSize;
  final Color borderColor;

  _TechBorderPainter({required this.cornerSize, required this.borderColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = borderColor.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();

    // Top Left (Straight then Cut)
    path.moveTo(0, cornerSize);
    path.lineTo(cornerSize, 0);
    path.lineTo(size.width - cornerSize, 0); // Top Edge

    // Top Right
    path.lineTo(size.width, cornerSize);
    path.lineTo(size.width, size.height - cornerSize); // Right Edge

    // Bottom Right
    path.lineTo(size.width - cornerSize, size.height);
    path.lineTo(cornerSize, size.height); // Bottom Edge

    // Bottom Left
    path.lineTo(0, size.height - cornerSize);
    path.close();

    canvas.drawPath(path, paint);

    // Add decorative "Connectors"
    final connectorPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.fill;

    // Top Right Blocks
    canvas.drawRect(
      Rect.fromLTWH(size.width - cornerSize - 20, -2, 4, 4),
      connectorPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width - cornerSize - 10, -2, 4, 4),
      connectorPaint,
    );

    // Bottom Left Blocks
    canvas.drawRect(
      Rect.fromLTWH(cornerSize + 5, size.height - 2, 8, 4),
      connectorPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TechClipper extends CustomClipper<Path> {
  final double cornerSize;

  _TechClipper({required this.cornerSize});

  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, cornerSize);
    path.lineTo(cornerSize, 0);
    path.lineTo(size.width - cornerSize, 0);
    path.lineTo(size.width, cornerSize);
    path.lineTo(size.width, size.height - cornerSize);
    path.lineTo(size.width - cornerSize, size.height);
    path.lineTo(cornerSize, size.height);
    path.lineTo(0, size.height - cornerSize);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
