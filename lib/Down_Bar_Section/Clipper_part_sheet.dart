import 'package:flutter/material.dart';

class WaveTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, 24);

    path.cubicTo(
      size.width * 0.25, 0,
      size.width * 0.35, 0,
      size.width * 0.5, 14,
    );

    path.cubicTo(
      size.width * 0.65, 28,
      size.width * 0.75, 28,
      size.width, 24,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
