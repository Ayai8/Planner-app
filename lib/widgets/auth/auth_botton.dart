import 'package:flutter/material.dart';


class AuthButton extends StatelessWidget {


final String text;

final VoidCallback onPressed;



const AuthButton({

super.key,

required this.text,

required this.onPressed,

});



@override
Widget build(BuildContext context){


return SizedBox(

width:double.infinity,

height:48,


child:ElevatedButton(

onPressed:onPressed,


style:ElevatedButton.styleFrom(

backgroundColor:Colors.teal,

shape:RoundedRectangleBorder(

borderRadius:BorderRadius.circular(18),

),

),


child:Row(

mainAxisAlignment:MainAxisAlignment.center,

children:[


Text(

text,

style:const TextStyle(

color:Colors.white,

fontWeight:FontWeight.bold,

),

),


const SizedBox(width:8),


const Icon(

Icons.arrow_forward,

color:Colors.white,

size:18,

)


],

),

),

);

}

}