import 'dart:ui';

import 'package:flutter/material.dart';

class GameCardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double radius = 24; // Matches your border radius
    double cutWidth = 80; // How far the cut goes left
    double cutHeight = 50; // How far the cut goes down

    Path path = Path();
    path.moveTo(radius, 0);
    path.lineTo(size.width - cutWidth - radius, 0);

    path.quadraticBezierTo(
      size.width - cutWidth,
      0,
      size.width - cutWidth,
      radius,
    );
    path.lineTo(size.width - cutWidth, cutHeight - radius);
    path.quadraticBezierTo(
      size.width - cutWidth,
      cutHeight,
      size.width - cutWidth + radius,
      cutHeight,
    );

    path.lineTo(size.width - radius, cutHeight);
    path.quadraticBezierTo(
      size.width,
      cutHeight,
      size.width,
      cutHeight + radius,
    );

    path.lineTo(size.width, size.height - radius);
    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width - radius,
      size.height,
    );

    path.lineTo(radius, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - radius);

    path.lineTo(0, radius);
    path.quadraticBezierTo(0, 0, radius, 0);

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
