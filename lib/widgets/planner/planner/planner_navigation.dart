import 'package:flutter/material.dart';

import 'package:planner_app/screens/planner/planner_calenderpage.dart';
import 'package:planner_app/screens/planner/planner_dailypage.dart';
import 'package:planner_app/screens/planner/planner_weeklypage.dart';


class PlannerNavigation extends StatelessWidget {
  const PlannerNavigation({super.key});


  @override
  Widget build(BuildContext context) {

    return Row(
      children: [

        Expanded(
          child: _NavigationButton(
            title: "Daily",
            icon: Icons.today_outlined,

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const PlannerDailyPage(),
                ),
              );
            },
          ),
        ),


        const SizedBox(width: 10),


        Expanded(
          child: _NavigationButton(
            title: "Weekly",
            icon: Icons.view_week_outlined,

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const PlannerWeeklyPage(),
                ),
              );
            },
          ),
        ),


        const SizedBox(width: 10),


        Expanded(
          child: _NavigationButton(
            title: "Calendar",
            icon: Icons.calendar_month_outlined,

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const PlannerCalendarPage(),
                ),
              );
            },
          ),
        ),

      ],
    );
  }
}



class _NavigationButton extends StatelessWidget {

  final String title;
  final IconData icon;
  final VoidCallback onTap;


  const _NavigationButton({
    required this.title,
    required this.icon,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {

    return InkWell(

      borderRadius: BorderRadius.circular(16),

      onTap: onTap,

      child: Container(

        padding: const EdgeInsets.symmetric(
          vertical: 12,
        ),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.circular(16),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),


        child: Column(

          children: [

            Icon(
              icon,
              size: 22,
              color: Colors.black87,
            ),


            const SizedBox(height: 6),


            Text(
              title,

              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),

          ],
        ),
      ),
    );
  }
}