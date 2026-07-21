import 'package:flutter/material.dart';

import 'package:planner_app/screens/planner/planner_add_page.dart';
import 'package:planner_app/screens/planner/planner_remindepage.dart';


class PlannerHeader extends StatelessWidget {
  const PlannerHeader({super.key});


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [

            Text(
              "July 2026",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),


            SizedBox(height: 4),


            Text(
              "Planner",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),



        Row(
          children: [

            // Reminder Button
            GestureDetector(
              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const PlannerRemindersPage(),
                  ),
                );

              },

              child: Container(
                height: 42,
                width: 42,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(14),
                ),

                child: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.deepPurple,
                ),
              ),
            ),


            const SizedBox(width: 10),



            // Add Task Button
            GestureDetector(
              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const PlannerAddTaskPage(),
                  ),
                );

              },

              child: Container(
                height: 42,
                width: 42,

                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius:
                      BorderRadius.circular(14),
                ),

                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
            ),

          ],
        ),

      ],
    );
  }
}