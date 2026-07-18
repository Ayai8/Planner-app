import 'package:flutter/material.dart';


class AuthHeader extends StatelessWidget {


final String title;
final String description;


const AuthHeader({

super.key,

required this.title,

required this.description,

});


@override
Widget build(BuildContext context){


return Column(

children:[


Text(

title,

textAlign:TextAlign.center,

style:const TextStyle(

fontSize:24,

fontWeight:FontWeight.bold,

),

),



const SizedBox(height:6),



Text(

description,

textAlign:TextAlign.center,

style:const TextStyle(

fontSize:14,

color:Colors.grey,

),

),


],


);

}

}