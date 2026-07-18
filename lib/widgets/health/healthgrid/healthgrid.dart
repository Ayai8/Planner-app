import 'package:flutter/material.dart';
import 'package:planner_app/widgets/health/healthgrid/bigstat.dart';


class HealthStatsGrid extends StatelessWidget {
  const HealthStatsGrid({super.key});


  @override
  Widget build(BuildContext context) {

    return GridView.count(

      // Number of columns
      crossAxisCount: 2,


      // Space between cards horizontally
      crossAxisSpacing: 18,


      // Space between cards vertically
      mainAxisSpacing: 18,


      // CHANGE:
      // Controls the height of each grid card
      // Increase number = shorter cards
      // Decrease number = taller cards
      childAspectRatio: 1.2,


      // Needed because this GridView is inside SingleChildScrollView
      shrinkWrap: true,


      physics: const NeverScrollableScrollPhysics(),



      children: const [


        BigStat(
          color: Colors.blue,
          icon: Icons.water_drop,
          label: "Water",
          value: "1.4 L",
          sub: "6 glasses today",
        ),



        BigStat(
          color: Colors.purple,
          icon: Icons.nightlight_round,
          label: "Sleep",
          value: "7h 20m",
          sub: "Good quality",
        ),



        BigStat(
          color: Colors.red,
          icon: Icons.favorite,
          label: "Heart",
          value: "72 bpm",
          sub: "Resting",
        ),



        BigStat(
          color: Colors.orange,
          icon: Icons.fitness_center,
          label: "Workout",
          value: "42 min",
          sub: "Cardio · 5.2 km",
        ),


      ],
    );
  }
}