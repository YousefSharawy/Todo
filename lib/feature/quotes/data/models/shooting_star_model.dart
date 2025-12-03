import 'dart:math';
import 'package:flutter/material.dart';
import 'package:todo/core/resources/color_manager.dart';

class Meteor {
  double x;
  double y; 
  double speed;
  double length;
  double thickness;

  static const double directionX = 0.7;   
  static const double directionY = 1.0;  

  static final Random _r = Random();

  Meteor({
    required this.x,
    required this.y,
    required this.speed,
    required this.length,
    required this.thickness,
  });

  factory Meteor.random() {
    return Meteor(
      x: _r.nextDouble() * 0.8 - 0.2,           
      y: -0.3 - _r.nextDouble() * 0.3,         
      speed: 0.004 + _r.nextDouble() * 0.012,
      length: 0.12 + _r.nextDouble() * 0.18,
      thickness: 1.5 + _r.nextDouble() * 2.5,
    );
  }

  void update() {
    x += directionX * speed;
    y += directionY * speed;
  }

  bool isOffScreen() {
    return y > 1.3 || x > 1.5 || x < -0.5;
  }

  void reset() {
    x = _r.nextDouble() * 0.8 - 0.2;
    y = -0.3 - _r.nextDouble() * 0.3;
    speed = 0.004 + _r.nextDouble() * 0.012;
    length = 0.12 + _r.nextDouble() * 0.18;
    thickness = 1.5 + _r.nextDouble() * 2.5;
  }
}

class MeteorShowerPainter extends CustomPainter {
  final List<Meteor> meteors;

  MeteorShowerPainter(this.meteors);

  @override
  void paint(Canvas canvas, Size size) {
    for (final m in meteors) {
      final headX = m.x * size.width;
      final headY = m.y * size.height;

      final tailX = headX - m.length * size.width * 0.7;
      final tailY = headY - m.length * size.height;

      // Glowing tail (faint, thick, very blurred)
      final tailPaint = Paint()
        ..color = ColorManager.textFieldLabel
        ..strokeWidth = m.thickness * 3
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1);

      // Bright head (smaller, intense glow)
      final headPaint = Paint()
        ..color = Colors.white
        ..strokeWidth = m.thickness
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0);

      // Draw long glowing tail
      canvas.drawLine(
        Offset(tailX, tailY),
        Offset(headX, headY),
        tailPaint,
      );

      // Draw bright meteor head
      canvas.drawLine(
        Offset(tailX, tailY),
        Offset(headX, headY),
        headPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}