import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedRainBackground extends StatefulWidget {
  final Widget child;
  const AnimatedRainBackground({super.key, required this.child});

  @override
  State<AnimatedRainBackground> createState() => _AnimatedRainBackgroundState();
}

class _AnimatedRainBackgroundState extends State<AnimatedRainBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<RainDrop> _drops = [];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    // Create raindrops
    for (int i = 0; i < 45; i++) {
      _drops.add(RainDrop.random());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return CustomPaint(
          painter: RainPainter(_drops, _controller.value),
          child: widget.child,
        );
      },
    );
  }
}

class RainDrop {
  double x;
  double y;
  double length;
  double speed;
  double opacity;

  RainDrop({
    required this.x,
    required this.y,
    required this.length,
    required this.speed,
    required this.opacity,
  });

  factory RainDrop.random() {
    final rand = Random();
    return RainDrop(
      x: rand.nextDouble() * 2000,
      y: rand.nextDouble() * 2000,
      length: rand.nextDouble() * 18 + 8,
      speed: rand.nextDouble() * 0.8 + 0.3,
      opacity: rand.nextDouble() * 0.4 + 0.2,
    );
  }
}

class RainPainter extends CustomPainter {
  final List<RainDrop> drops;
  final double progress;

  RainPainter(this.drops, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    for (var drop in drops) {
      final dy = drop.y + (progress * drop.speed * size.height);

      paint.color = Colors.black.withOpacity(drop.opacity);

      canvas.drawLine(
        Offset(drop.x % size.width, dy % size.height),
        Offset(drop.x % size.width, (dy + drop.length) % size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant RainPainter oldDelegate) => true;
}
