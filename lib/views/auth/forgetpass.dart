import 'package:flutter/material.dart';

import 'package:planner_app/widgets/auth/auth_botton.dart';
import 'package:planner_app/widgets/auth/authicon.dart';
import 'package:planner_app/widgets/auth/auth_footer.dart';
import 'package:planner_app/widgets/auth/auth_header.dart';



class ForgotPasswordSentPage extends StatelessWidget {


  const ForgotPasswordSentPage({
    super.key,
  });



  @override
  Widget build(BuildContext context){


    return Scaffold(

      backgroundColor: Colors.white,


      body: SafeArea(


        child: SingleChildScrollView(


          padding: const EdgeInsets.all(24),


          child: Column(


            mainAxisSize: MainAxisSize.min,


            children: [



              Align(

                alignment: Alignment.centerLeft,


                child: TextButton.icon(


                  onPressed: (){


                    Navigator.pop(context);


                  },


                  icon: const Icon(

                    Icons.arrow_back,

                    size:18,

                  ),



                  label: const Text(

                    "Back to sign in",

                  ),


                ),


              ),





              const SizedBox(height:40),





              const AuthIcon(

                child: Icon(

                  Icons.check_circle_outline,

                  color: Colors.white,

                  size:28,

                ),

              ),





              const SizedBox(height:24),





              const AuthHeader(

                title:"Check your inbox",


                description:
                "We've sent a password reset link to your email. Follow the instructions to create a new password.",

              ),





              const SizedBox(height:30),





              AuthButton(

                text:"Back to sign in",


                onPressed:(){


                  Navigator.pushReplacementNamed(

                    context,

                    "/auth",

                  );


                },

              ),





              const SizedBox(height:80),





              AuthFooter(

                isSignIn:true,


                onPressed:(){


                  Navigator.pushReplacementNamed(

                    context,

                    "/auth",

                  );


                },

              ),




            ],


          ),


        ),


      ),


    );


  }


}