import 'package:flutter/material.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          "Quick actions",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          children: const [

            QuickAction(
              icon: Icons.account_balance_wallet,
              label: "Expense",
              color: Colors.orange,
            ),

            QuickAction(
              icon: Icons.check_box,
              label: "Task",
              color: Colors.green,
            ),

            QuickAction(
              icon: Icons.water_drop,
              label: "Water",
              color: Colors.blue,
            ),

            QuickAction(
              icon: Icons.medication,
              label: "Medicine",
              color: Colors.red,
            ),

          ],
        ),
      ],
    );
  }
}


class QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const QuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),

            child: Icon(
              icon,
              size: 22,
              color: color,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),

        ],
      ),
    );
  }
}