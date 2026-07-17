import 'package:flutter/material.dart';
import 'package:planner_app/widgets/health/healthcard.dart/ministat.dart';
import 'package:planner_app/widgets/health/healthcard.dart/ringchart.dart';



class HealthSummaryCard extends StatelessWidget {
  const HealthSummaryCard({super.key});


  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(20),


      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(28),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
          ),

        ],
      ),


      child: Row(

        children: [


          // Left side circle chart
          const RingChart(),



          const SizedBox(width: 20),



          // Right side statistics
          Expanded(

            child: Column(

              children: const [

                MiniStat(
                  dotColor: Colors.green,
                  label: "Move",
                  value: "620 / 800 kcal",
                ),


                SizedBox(height: 10),


                MiniStat(
                  dotColor: Colors.blue,
                  label: "Water",
                  value: "1.4 / 2.5 L",
                ),


                SizedBox(height: 10),


                MiniStat(
                  dotColor: Colors.orange,
                  label: "Steps",
                  value: "7,842 / 10k",
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}