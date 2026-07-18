import 'package:flutter/material.dart';

class AuthFooter extends StatelessWidget {

  final bool isSignIn;
  final VoidCallback onPressed;


  const AuthFooter({
    super.key,
    required this.isSignIn,
    required this.onPressed,
  });


  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(top: 24),

      child: Center(

        child: RichText(

          text: TextSpan(

            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),

            children: [

              TextSpan(
                text: isSignIn
                    ? "Don't have an account? "
                    : "Already have an account? ",
              ),


              WidgetSpan(

                child: GestureDetector(

                  onTap: onPressed,

                  child: Text(

                    isSignIn
                        ? "Create one"
                        : "Sign in",

                    style: const TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.w600,
                    ),

                  ),

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }
}