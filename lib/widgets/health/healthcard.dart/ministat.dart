import 'package:flutter/material.dart';


class MiniStat extends StatelessWidget {

  final Color dotColor;
  final String label;
  final String value;


  const MiniStat({
    super.key,
    required this.dotColor,
    required this.label,
    required this.value,
  });



  @override
  Widget build(BuildContext context) {

    return Row(

      children: [

        // colored circle
        Container(

          width: 8,
          height: 8,

          decoration: BoxDecoration(

            color: dotColor,

            shape: BoxShape.circle,

          ),
        ),



        const SizedBox(width: 8),



        // Label
        SizedBox(

          width: 45,

          child: Text(

            label,

            style: const TextStyle(

              fontSize: 12,

              color: Colors.grey,

            ),
          ),
        ),



        // Value
        Text(

          value,

          style: const TextStyle(

            fontSize: 12,

            fontWeight: FontWeight.w600,

          ),
        ),

      ],
    );
  }
}