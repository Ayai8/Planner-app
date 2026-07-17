import 'dart:math';
import 'package:flutter/material.dart';
import 'package:planner_app/widgets/finance/spendingbycategory.dart/donutpainter.dart';


class DonutChart extends StatelessWidget {
  const DonutChart({super.key});


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      height: 96,

      child: Stack(
        alignment: Alignment.center,

        children: [

          CustomPaint(
            size: const Size(96,96),
            painter: DonutPainter(),
          ),


          Container(
            width: 65,
            height: 65,

            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),

            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  "Total",
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),


                Text(
                  "\$1,780",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),
          )

        ],
      ),
    );
  }
}