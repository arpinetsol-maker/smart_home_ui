import 'package:flutter/material.dart';

class ConcentricCirclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, 100, outerPaint);

    final middlePaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 70, middlePaint);

    final innerPaint = Paint()
      ..color = Colors.grey.shade500
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 40, innerPaint);

    // // CENTER CIRCLE (purple)
    // final centerPaint = Paint()
    //   ..color = Colors.deepPurple.shade200
    //   ..style = PaintingStyle.fill;

    // canvas.drawCircle(center, 35, centerPaint);

    // OPTIONAL: Borders on top
    final borderPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(center, 100, borderPaint);
    canvas.drawCircle(center, 70, borderPaint);
    canvas.drawCircle(center, 40, borderPaint);
    // canvas.drawCircle(center, 35, borderPaint);
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
