import 'package:flutter/material.dart';

class RotatingBorder extends CustomPainter {
  final double rotatingAngle;
  RotatingBorder(this.rotatingAngle);
  @override
  void paint(Canvas canvas, Size size) {
    var Size(:width, :height) = size;
    var rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, width, height),
      Radius.circular(20),
    );

    Paint borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.75
      ..shader = LinearGradient(
        transform: GradientRotation(rotatingAngle),
        colors: [Colors.transparent, const Color.fromARGB(146, 255, 255, 255)],
      ).createShader(Rect.fromLTWH(0, 0, width, height));
    canvas.drawRRect(rrect, borderPaint);
  }

  @override
  bool shouldRepaint(covariant RotatingBorder oldDelegate) {
    return oldDelegate.rotatingAngle != rotatingAngle;
  }
}
