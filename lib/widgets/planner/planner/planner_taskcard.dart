import 'package:flutter/material.dart';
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
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
  children: [
    // Time Column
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
        const SizedBox(height: 20),////////////////
        Text(
          time,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),

    const SizedBox(width: 25),/////////

    // Colored Line
    Container(
      width: 5,
      height: 55,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
    ),

    const SizedBox(width: 20),////////

    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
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

    Column(
      children: [
        if (done)
          const Icon(
            Icons.check_circle,
            color: Colors.green,
          ),

        if (recurring)
          const Icon(Icons.repeat),
      ],
    ),
  ],
)
    );
  }
}