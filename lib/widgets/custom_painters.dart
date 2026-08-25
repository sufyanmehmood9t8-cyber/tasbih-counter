import 'package:flutter/material.dart';
import 'dart:math' as math;

class MosquePainter extends CustomPainter {
  final Color? color;
  MosquePainter({this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color ?? const Color.fromRGBO(0, 0, 0, 0.15)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);
    
    double w = size.width;
    double h = size.height;

    path.lineTo(0, h * 0.8);
    path.quadraticBezierTo(w * 0.1, h * 0.7, w * 0.2, h * 0.8);
    
    path.lineTo(w * 0.2, h * 0.4);
    path.lineTo(w * 0.25, h * 0.4);
    path.lineTo(w * 0.25, h * 0.8);

    path.lineTo(w * 0.3, h * 0.8);
    path.quadraticBezierTo(w * 0.5, h * 0.2, w * 0.7, h * 0.8);

    path.lineTo(w * 0.75, h * 0.3);
    path.lineTo(w * 0.8, h * 0.3);
    path.lineTo(w * 0.8, h * 0.8);

    path.quadraticBezierTo(w * 0.9, h * 0.7, w, h * 0.8);
    
    path.lineTo(w, h);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TasbihPainter extends CustomPainter {
  final Color? color;
  TasbihPainter({this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color ?? Colors.white
      ..style = PaintingStyle.fill;

    double centerX = size.width / 2;
    double centerY = size.width / 2;
    double radius = size.width * 0.35;

    int beadCount = 7;
    for (int i = 0; i < beadCount; i++) {
        double angle = -math.pi / 2 + (i - beadCount / 2 + 0.5) * 0.7;
        double x = centerX + radius * 1.2 * math.cos(angle);
        double y = centerY + radius * math.sin(angle);
        canvas.drawCircle(Offset(x, y), 8, paint);
    }

    final tasselPath = Path();
    tasselPath.moveTo(centerX - 10, centerY + radius * 0.5);
    tasselPath.lineTo(centerX + 10, centerY + radius * 0.5);
    tasselPath.lineTo(centerX + 5, centerY + radius * 1.2);
    tasselPath.lineTo(centerX - 5, centerY + radius * 1.2);
    tasselPath.close();
    canvas.drawPath(tasselPath, paint);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(centerX, centerY + radius * 1.4), width: 14, height: 20),
        const Radius.circular(4),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
