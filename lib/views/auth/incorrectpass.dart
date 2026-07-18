import 'package:flutter/material.dart';

import 'package:planner_app/widgets/auth/auth_botton.dart';
import 'package:planner_app/widgets/auth/authicon.dart';
import 'package:planner_app/widgets/auth/auth_field.dart';
import 'package:planner_app/widgets/auth/auth_header.dart';


class ForgotPasswordPage extends StatefulWidget {

  const ForgotPasswordPage({
    super.key,
  });


  @override
  State<ForgotPasswordPage> createState() =>
      _ForgotPasswordPageState();

}



class _ForgotPasswordPageState extends State<ForgotPasswordPage>{


  final emailController = TextEditingController();



  void sendResetLink(){

    Navigator.pushNamed(
      context,
      "/forgot-password-sent",
    );

  }



  @override
  void dispose(){

    emailController.dispose();

    super.dispose();

  }




  @override
  Widget build(BuildContext context){


    return Scaffold(

      backgroundColor: Colors.white,


      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(24),


          child: Column(

            crossAxisAlignment: CrossAxisAlignment.center,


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

                  Icons.key_outlined,

                  color: Colors.white,

                  size:28,

                ),

              ),




              const SizedBox(height:24),




              const AuthHeader(

                title: "Forgot password?",

                description:
                "No worries, enter your email and we'll send you a link to reset it.",

              ),




              const SizedBox(height:30),




              AuthField(

                controller: emailController,

                icon: Icons.mail_outline,

                hint:"Email address",

                keyboardType:
                TextInputType.emailAddress,

              ),




              const SizedBox(height:20),




              AuthButton(

                text:"Send reset link",

                onPressed:sendResetLink,

              ),



            ],

          ),

        ),

      ),

    );

  }

}