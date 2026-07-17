import 'package:flutter/material.dart';
import 'package:planner_app/widgets/health/dailyhabits/habitsline.dart';



class DailyHabits extends StatelessWidget {
  const DailyHabits({super.key});


  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,


      children: [

        // Header
        Row(

          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,


          children: [

            const Text(

              "Daily habits",

              style: TextStyle(

                fontSize: 16,

                fontWeight: FontWeight.w600,

              ),
            ),



            const Text(

              "Manage",

              style: TextStyle(

                fontSize: 12,

                fontWeight: FontWeight.w500,

                color: Colors.green,

              ),
            ),

          ],
        ),



        const SizedBox(height: 12),



        Column(

          children: const [

            HabitRow(

              icon: "🧘",

              title: "Meditate",

              streak: 12,

              percentage: 100,

            ),


            SizedBox(height: 10),



            HabitRow(

              icon: "📖",

              title: "Read 20 pages",

              streak: 8,

              percentage: 60,

            ),



            SizedBox(height: 10),



            HabitRow(

              icon: "💧",

              title: "Drink water",

              streak: 21,

              percentage: 56,

            ),

          ],
        ),

      ],
    );
  }
}