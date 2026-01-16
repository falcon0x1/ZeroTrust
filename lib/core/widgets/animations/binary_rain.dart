import 'package:flutter/material.dart';
import 'dart:math';
import '../../../core/constants/app_colors.dart';

class BinaryRain extends StatefulWidget {
  final Widget child;
  const BinaryRain({super.key, required this.child});

  @override
  State<BinaryRain> createState() => _BinaryRainState();
}

class _BinaryRainState extends State<BinaryRain>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<_Stream> _streams = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_streams.isEmpty) {
      final size = MediaQuery.of(context).size;
      final columns = (size.width / 14).floor(); // 14px assumed font width

      for (int i = 0; i < columns; i++) {
        _streams.add(
          _Stream(
            x: i * 14.0,
            speed: 2 + _random.nextDouble() * 4,
            length: 5 + _random.nextInt(15),
            delay: _random.nextDouble() * 100,
          ),
        );
      }
    }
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
        // Rain Layer
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                painter: _BinaryRainPainter(
                  streams: _streams,
                  time:
                      DateTime.now().millisecondsSinceEpoch /
                      50.0, // Slowed down time
                ),
              );
            },
          ),
        ),
        // Content Layer
        widget.child,
      ],
    );
  }
}

class _Stream {
  final double x;
  final double speed;
  final int length;
  final double delay;

  _Stream({
    required this.x,
    required this.speed,
    required this.length,
    required this.delay,
  });
}

class _BinaryRainPainter extends CustomPainter {
  final List<_Stream> streams;
  final double time;

  _BinaryRainPainter({required this.streams, required this.time});

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    for (var stream in streams) {
      double y =
          ((time * stream.speed) + stream.delay) %
          (size.height + stream.length * 14);

      for (int i = 0; i < stream.length; i++) {
        final charY = y - (i * 14);
        if (charY < -14 || charY > size.height) continue;

        // Opacity fades out towards the tail
        double opacity = 1.0 - (i / stream.length);
        if (opacity < 0.1) opacity = 0.1;

        // Head of the stream is brighter
        Color color = i == 0
            ? AppColors.critical.withValues(alpha: 0.8)
            : AppColors.critical.withValues(alpha: 0.2 * opacity);

        textPainter.text = TextSpan(
          text: (Random().nextInt(2)).toString(), // 0 or 1
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontFamily: 'monospace',
            fontWeight: i == 0 ? FontWeight.bold : FontWeight.normal,
          ),
        );

        textPainter.layout();
        textPainter.paint(canvas, Offset(stream.x, charY));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BinaryRainPainter oldDelegate) => true;
}
