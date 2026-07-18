import 'package:flutter/material.dart';


class AuthIcon extends StatelessWidget {

  final Widget child;


  const AuthIcon({
    super.key,
    required this.child,
  });



  @override
  Widget build(BuildContext context) {

    return Container(

      width: 56,

      height: 56,


      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(16),


        gradient: const LinearGradient(

          colors: [

            Color(0xff4CAF50),
            Color(0xff26A69A),

          ],

        ),


        boxShadow: [

          BoxShadow(

            color: Colors.greenAccent,

            blurRadius: 20,

            spreadRadius: 1,

          ),

        ],

      ),


      child: Center(

        child: child,

      ),

    );

  }

}