import 'package:flutter/material.dart';
import 'package:planner_app/screens/planner/planner_edit_page.dart';
import 'package:planner_app/widgets/planner/planner/planner_chipwidget.dart';

class TaskCard extends StatelessWidget {
  final String time;
  final String title;
  final String category;
  final String priority;
  final Color color;
  final bool done;
  final bool recurring;

  const TaskCard({
    super.key,
    required this.time,
    required this.title,
    required this.category,
    required this.priority,
    required this.color,
    this.done = false,
    this.recurring = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const PlannerEditPage(),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            // Time
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  "Time",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(width: 25),

            // Colored line
            Container(
              width: 5,
              height: 55,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(width: 20),

            // Task information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      decoration:
                          done ? TextDecoration.lineThrough : TextDecoration.none,
                      color: done ? Colors.grey : Colors.black,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      ChipWidget(
                        text: category,
                        color: color,
                      ),
                      const SizedBox(width: 8),
                      ChipWidget(
                        text: priority,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Status icons
            Column(
              children: [
                if (done)
                  const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                  ),

                if (recurring)
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(Icons.repeat),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}