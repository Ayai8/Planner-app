import 'package:flutter/material.dart';


class CatLine extends StatelessWidget {

  final Color color;
  final String label;
  final String value;


  const CatLine({
    super.key,
    required this.color,
    required this.label,
    required this.value,
  });


  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),

      child: Row(
        children: [

          Container(
            width: 8,
            height: 8,

            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),


          const SizedBox(width: 8),


          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black87,
              ),
            ),
          ),


          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),

        ],
      ),
    );
  }
}