import 'dart:math';
import 'package:flutter/material.dart';


class RingChart extends StatelessWidget {
  const RingChart({super.key});


  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: 96,
      height: 96,

      child: Stack(

        alignment: Alignment.center,

        children: [

          CustomPaint(
            size: const Size(96, 96),
            painter: RingChartPainter(),
          ),



          Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: const [

              Text(
                "78%",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),


              Text(
                "daily",
                style: TextStyle(
                  fontSize: 9,
                  color: Colors.grey,
                ),
              ),

            ],
          ),

        ],
      ),
    );
  }
}



class RingChartPainter extends CustomPainter {


  @override
  void paint(Canvas canvas, Size size) {


    final center = Offset(
      size.width / 2,
      size.height / 2,
    );



    // Outer ring radius
    final outerRadius = 42.0;



    // Inner ring radius
    final innerRadius = 30.0;



    final outerBackgroundPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..color = Colors.grey.withOpacity(.2);



    final outerProgressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..color = Colors.green;



    final innerBackgroundPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..color = Colors.grey.withOpacity(.2);



    final innerProgressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..color = Colors.blue;



    // Outer gray circle
    canvas.drawCircle(
      center,
      outerRadius,
      outerBackgroundPaint,
    );



    // Outer green progress
    canvas.drawArc(

      Rect.fromCircle(
        center: center,
        radius: outerRadius,
      ),

      -pi / 2,

      2 * pi * .78,

      false,

      outerProgressPaint,
    );



    // Inner gray circle
    canvas.drawCircle(
      center,
      innerRadius,
      innerBackgroundPaint,
    );



    // Inner blue progress
    canvas.drawArc(

      Rect.fromCircle(
        center: center,
        radius: innerRadius,
      ),


      -pi / 2,


      2 * pi * .52,


      false,


      innerProgressPaint,
    );

  }



  @override
  bool shouldRepaint(
    CustomPainter oldDelegate,
  ) {
    return false;
  }
}