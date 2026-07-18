import 'package:flutter/material.dart';

class AuthTabs extends StatelessWidget {
  final bool isSignIn;
  final VoidCallback onSignIn;
  final VoidCallback onSignUp;

  const AuthTabs({
    super.key,
    required this.isSignIn,
    required this.onSignIn,
    required this.onSignUp,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,

      padding: const EdgeInsets.all(4),

      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),


      child: Row(
        children: [

          Expanded(
            child: _TabButton(
              title: "Sign in",
              active: isSignIn,
              onTap: onSignIn,
            ),
          ),


          Expanded(
            child: _TabButton(
              title: "Sign up",
              active: !isSignIn,
              onTap: onSignUp,
            ),
          ),


        ],
      ),
    );
  }
}



class _TabButton extends StatelessWidget {

  final String title;
  final bool active;
  final VoidCallback onTap;


  const _TabButton({
    required this.title,
    required this.active,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 200),

        alignment: Alignment.center,


        decoration: BoxDecoration(

          color: active 
              ? Colors.white 
              : Colors.transparent,


          borderRadius: BorderRadius.circular(12),


          boxShadow: active
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ]
              : [],

        ),


        child: Text(

          title,

          style: TextStyle(

            fontSize: 14,

            fontWeight: FontWeight.w600,

            color: active
                ? Colors.black87
                : Colors.grey,

          ),

        ),

      ),
    );
  }
}