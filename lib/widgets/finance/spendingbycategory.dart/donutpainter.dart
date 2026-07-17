import 'dart:math';
import 'package:flutter/material.dart';


class DonutSection {
  final double percent;
  final Color color;

  DonutSection(
    this.percent,
    this.color,
  );
}


class DonutPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );


    final radius = size.width / 2;


    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.butt;



    // Chart data
    final sections = [
      DonutSection(
        0.35,
        Colors.green,
      ),

      DonutSection(
        0.25,
        Colors.blue,
      ),

      DonutSection(
        0.20,
        Colors.orange,
      ),

      DonutSection(
        0.12,
        Colors.purple,
      ),

      DonutSection(
        0.08,
        Colors.red,
      ),
    ];



    // Start from the top of the circle
    double startAngle = -pi / 2;



    for (var section in sections) {

      // Convert percentage into radians
      final sweepAngle =
          section.percent * 2 * pi;


      paint.color = section.color;



      canvas.drawArc(

        Rect.fromCircle(
          center: center,
          radius: radius - 10,
        ),


        startAngle,


        sweepAngle,


        false,


        paint,
      );



      // Move starting point for next section
      startAngle += sweepAngle;
    }
  }



  @override
  bool shouldRepaint(
    CustomPainter oldDelegate,
  ) {
    return false;
  }
}