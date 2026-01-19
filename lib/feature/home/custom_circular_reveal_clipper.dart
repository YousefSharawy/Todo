import 'dart:ui';

import 'package:flutter/material.dart';

class CustomCircularRevealClipper extends CustomClipper<Path> {
  final double fraction;
  final Alignment centerAlignment;

  CustomCircularRevealClipper({
    required this.fraction,
    this.centerAlignment = Alignment.center,
  });

  @override
  Path getClip(Size size) {
    final center = Offset(
      size.width * (centerAlignment.x + 1) / 2,
      size.height * (centerAlignment.y + 1) / 2,
    );

    final maxRadius = _calculateMaxRadius(size, center);
    final radius = fraction * maxRadius;

    return Path()..addOval(Rect.fromCircle(center: center, radius: radius));
  }

  double _calculateMaxRadius(Size size, Offset center) {
    final distances = [
      (center - Offset(0, 0)).distance,
      (center - Offset(size.width, 0)).distance,
      (center - Offset(0, size.height)).distance,
      (center - Offset(size.width, size.height)).distance,
    ];
    return distances.reduce((a, b) => a > b ? a : b);
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}