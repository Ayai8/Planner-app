import 'package:flutter/material.dart';

class UpcomingSection extends StatelessWidget {
  const UpcomingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Upcoming",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            Text(
              "View all",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.green,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        const UpcomingRow(
          icon: Icons.medication,
          color: Colors.red,
          title: "Vitamin D",
          subtitle: "Daily · 9:00 AM",
          trailing: "in 20m",
        ),

        SizedBox(height: 10),

        const UpcomingRow(
          icon: Icons.account_balance_wallet,
          color: Colors.orange,
          title: "Electricity bill",
          subtitle: "Due tomorrow",
          trailing: "\$84.20",
        ),

        SizedBox(height: 10),

        const UpcomingRow(
          icon: Icons.calendar_month,
          color: Colors.blue,
          title: "Team standup",
          subtitle: "Today · 2:00 PM",
          trailing: "Zoom",
        ),

        SizedBox(height: 10),

        const UpcomingRow(
          icon: Icons.flag,
          color: Colors.green,
          title: "Read 20 pages",
          subtitle: "Reading goal",
          trailing: "12/20",
        ),
      ],
    );
  }
}

class UpcomingRow extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String trailing;

  const UpcomingRow({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.trailing,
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
            color: Colors.black.withOpacity(.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [

          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Text(
            trailing,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}