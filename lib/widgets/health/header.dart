import 'package:flutter/material.dart';

class HealthHeader extends StatelessWidget {
  final VoidCallback? onAddTap;

  const HealthHeader({
    super.key,
    this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        // Left side text
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: const [

            Text(
              "You're doing great 💪",
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),


            SizedBox(height: 4),


            Text(
              "Health",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),



        // Add button
        GestureDetector(
          onTap: onAddTap,
          child: Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: Colors.green.withOpacity(.15),
              borderRadius: BorderRadius.circular(14),
            ),


            child: const Icon(
              Icons.add,
              size: 20,
              color: Colors.green,
            ),
          ),
        ),

      ],
    );
  }
}