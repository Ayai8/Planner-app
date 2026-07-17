import 'package:flutter/material.dart';



class TodayGlance extends StatelessWidget {
  const TodayGlance({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Today at a glance",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            Text(
              "See all",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Cards Grid
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.3,
          children: [

              GlanceCard(
  icon: Icons.account_balance_wallet,
  label: "Spending",
  value: "\$42",
  sub: "of \$80",
  color: Colors.orange,
  progress: 0.52,
),

GlanceCard(
  icon: Icons.local_drink_rounded,
  label: "Water",
  value: "1.4L",
  sub: "of 2.5L",
  color: Colors.blue,
  progress: 0.56,
),

GlanceCard(
  icon: Icons.check_box,
  label: "Tasks",
  value: "5/8",
  sub: "in progress",
  color: Colors.green,
  progress: 0.62,
),

GlanceCard(
  icon: Icons.sentiment_satisfied,
  label: "Mood",
  value: "Great",
  sub: "today",
  color: Colors.purple,
  progress: 0.85,
),

GlanceCard(
  icon: Icons.nightlight,
  label: "Sleep",
  value: "7h 20m",
  sub: "last night",
  color: Colors.indigo,
  progress: 0.80,
),

GlanceCard(
  icon: Icons.local_fire_department,
  label: "Calories",
  value: "1,240",
  sub: "of 2,000",
  color: Colors.red,
  progress: 0.62,
),
          ],
        ),
      ],
    );
  }
}


class GlanceCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String sub;
  final Color color;
  final double progress;

  const GlanceCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.sub,
    required this.color,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Icon + Label
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: color,
                ),
              ),

              //const SizedBox(width: 20),
const Spacer(),
              Text(
                label,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(
            sub,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
            ),
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}