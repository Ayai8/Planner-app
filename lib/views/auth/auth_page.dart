import 'package:flutter/material.dart';

import 'package:planner_app/widgets/auth/auth_botton.dart';
import 'package:planner_app/widgets/auth/authdriver.dart';
import 'package:planner_app/widgets/auth/authtabs.dart';
import 'package:planner_app/widgets/auth/passwordfield.dart';
import 'package:planner_app/views/home.dart';
import '../../widgets/auth/auth_header.dart';
import '../../widgets/auth/auth_field.dart';
import '../../widgets/auth/social_button.dart';
import '../../widgets/auth/auth_footer.dart';


class AuthPage extends StatefulWidget {

  const AuthPage({
    super.key,
  });


  @override
  State<AuthPage> createState() => _AuthPageState();

}



class _AuthPageState extends State<AuthPage> {


  bool isSignIn = true;


  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();


void submit() {

  // Basic validation

  if (emailController.text.trim().isEmpty ||
      passwordController.text.trim().isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Please fill in all required fields."),
      ),
    );

    return;
  }

  if (!isSignIn) {

    if (nameController.text.trim().isEmpty ||
        confirmPasswordController.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please complete all fields."),
        ),
      );

      return;
    }

    if (passwordController.text !=
        confirmPasswordController.text) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Passwords do not match."),
        ),
      );

      return;
    }

  }

  // TODO: Firebase Authentication later

 Navigator.pushReplacementNamed(
  context,
  "/home",

  );

}

  @override
  void dispose(){

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();

  }



  @override
  Widget build(BuildContext context){


    return Scaffold(

      backgroundColor: Colors.white,


      body: SafeArea(

        child: SingleChildScrollView(

          child: Padding(

            padding: const EdgeInsets.symmetric(
              horizontal:24,
              vertical:40,
            ),


            child: Column(

              mainAxisSize: MainAxisSize.min,


              children: [



                const SizedBox(height:20),



                AuthHeader(

                  title: isSignIn
                      ? "Welcome back 👋"
                      : "Create your account",


                  description: isSignIn
                      ? "Sign in to continue your journey"
                      : "Start organizing your life today",

                ),





                const SizedBox(height:30),




                AuthTabs(

                  isSignIn:isSignIn,


                  onSignIn:(){

                    setState((){

                      isSignIn=true;

                    });

                  },


                  onSignUp:(){

                    setState((){

                      isSignIn=false;

                    });

                  },

                ),




                const SizedBox(height:20),





                if(!isSignIn)...[


                  AuthField(

                    controller:nameController,

                    icon:Icons.person_outline,

                    hint:"Full name",

                  ),


                  const SizedBox(height:12),

                ],





                AuthField(

                  controller:emailController,

                  icon:Icons.mail_outline,

                  hint:"Email address",

                  keyboardType:
                  TextInputType.emailAddress,

                ),





                const SizedBox(height:12),





                PasswordField(

                  controller:passwordController,

                  hint:"Password",

                ),






                if(!isSignIn)...[


                  const SizedBox(height:12),



                  PasswordField(

                    controller:confirmPasswordController,

                    hint:"Confirm password",

                  ),


                ],






                if(isSignIn)...[


                  const SizedBox(height:8),


                  Align(

                    alignment:Alignment.centerRight,


                    child:GestureDetector(

                      onTap:(){

                        Navigator.pushNamed(
                          context,
                          "/forgot-password",
                        );

                      },


                      child:const Text(

                        "Forgot password?",


                        style:TextStyle(

                          color:Colors.teal,

                          fontSize:12,

                          fontWeight:FontWeight.w600,

                        ),

                      ),

                    ),

                  ),

                ],





                const SizedBox(height:18),





                AuthButton(

                  text:isSignIn
                      ? "Sign in"
                      : "Create account",


                  onPressed:submit,

                ),






                if(isSignIn)...[



                  const SizedBox(height:25),



                  const AuthDivider(),



                  const SizedBox(height:20),





                  Row(

                    children:[


                      Expanded(

                        child:SocialButton(

                          icon:Icons.g_mobiledata,

                          label:"Google",

                        ),

                      ),



                      const SizedBox(width:12),



                      Expanded(

                        child:SocialButton(

                          icon:Icons.apple,

                          label:"Apple",

                        ),

                      ),



                    ],

                  ),


                ],





                const SizedBox(height:50),





                AuthFooter(

                  isSignIn:isSignIn,


                  onPressed:(){

                    setState((){

                      isSignIn=!isSignIn;

                    });

                  },

                ),



              ],


            ),

          ),

        ),

      ),

    );


  }


}