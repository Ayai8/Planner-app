import 'package:flutter/material.dart';

class AuthDivider extends StatelessWidget {
  final String text;

  const AuthDivider({
    super.key,
    this.text = "or continue with",
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 20,
      ),

      child: Row(
        children: [

          Expanded(
            child: Container(
              height: 1,
              color: Colors.grey.shade300,
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),

            child: Text(
              text.toUpperCase(),

              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade500,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),


          Expanded(
            child: Container(
              height: 1,
              color: Colors.grey.shade300,
            ),
          ),

        ],
      ),
    );
  }
}