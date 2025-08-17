import 'package:flutter/material.dart';

class CurvedBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.white.withOpacity(0.8)
          ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.4); // Start from left side, 40% from the top

    // Create a curved line to the right side
    path.quadraticBezierTo(
      size.width * 0.5, // Control point x (middle of screen)
      size.height * 0.2, // Control point y (makes the curve bend upward)
      size.width, // End point x (right side)
      size.height * 0.4, // End point y (40% from the top)
    );

    // Draw line to bottom right corner
    path.lineTo(size.width, size.height);

    // Draw line to bottom left corner
    path.lineTo(0, size.height);

    // Close the path to starting point
    path.close();

    // Draw the shape
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
