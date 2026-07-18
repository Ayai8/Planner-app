import 'package:flutter/material.dart';


class SocialButton extends StatelessWidget {

  final IconData icon;
  final String label;


  const SocialButton({

    super.key,

    required this.icon,

    required this.label,

  });



  @override
  Widget build(BuildContext context) {


    return SizedBox(

      height: 44,

      width: double.infinity,


      child: OutlinedButton(


        onPressed: () {

          // Google / Apple login logic here

        },


        style: OutlinedButton.styleFrom(


          backgroundColor: Colors.white,


          side: BorderSide(

            color: Colors.grey.shade300,

          ),


          shape: RoundedRectangleBorder(

            borderRadius: BorderRadius.circular(18),

          ),

        ),



        child: Row(

          mainAxisAlignment: MainAxisAlignment.center,


          children: [


            Icon(

              icon,

              size: 18,

              color: Colors.black87,

            ),



            const SizedBox(width: 8),



            Text(

              label,

              style: const TextStyle(

                fontSize: 14,

                fontWeight: FontWeight.w500,

                color: Colors.black87,

              ),

            ),


          ],

        ),

      ),

    );

  }

}