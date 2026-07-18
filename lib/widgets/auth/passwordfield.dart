import 'package:flutter/material.dart';



class PasswordField extends StatefulWidget {

  final TextEditingController controller;
  final String hint;


  const PasswordField({

    super.key,

    required this.controller,

    required this.hint,

  });



  @override
  State<PasswordField> createState() =>
      _PasswordFieldState();

}



class _PasswordFieldState extends State<PasswordField> {


bool showPassword = false;



@override
Widget build(BuildContext context) {


return TextField(

controller: widget.controller,


obscureText: !showPassword,


decoration: InputDecoration(


prefixIcon: const Icon(

Icons.lock_outline,

size: 18,

color: Colors.grey,

),



hintText: widget.hint,



suffixIcon: IconButton(

onPressed: () {


setState(() {

showPassword = !showPassword;

});


},



icon: Icon(
  showPassword
      ? Icons.visibility_off_outlined
      : Icons.visibility_outlined,

  size: 18,

  color: Colors.grey,
),
),



filled: true,

fillColor: Colors.grey.shade100,



border: OutlineInputBorder(

borderRadius: BorderRadius.circular(18),

borderSide: BorderSide.none,

),



enabledBorder: OutlineInputBorder(

borderRadius: BorderRadius.circular(18),

borderSide: BorderSide.none,

),



focusedBorder: OutlineInputBorder(

borderRadius: BorderRadius.circular(18),

borderSide: const BorderSide(

color: Colors.teal,

),

),



contentPadding: const EdgeInsets.symmetric(

horizontal: 16,

vertical: 14,

),


),


);

}

}