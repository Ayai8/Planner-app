import 'package:flutter/material.dart';


class AuthField extends StatelessWidget {


final TextEditingController controller;

final IconData icon;

final String hint;

final TextInputType? keyboardType;



const AuthField({

super.key,

required this.controller,

required this.icon,

required this.hint,

this.keyboardType,

});



@override
Widget build(BuildContext context){


return TextField(

controller:controller,

keyboardType:keyboardType,


decoration:InputDecoration(

prefixIcon:Icon(icon,size:18),


hintText:hint,


filled:true,

fillColor:Colors.grey.shade100,


border:OutlineInputBorder(

borderRadius:BorderRadius.circular(18),

borderSide:BorderSide.none,

),

),

);

}

}