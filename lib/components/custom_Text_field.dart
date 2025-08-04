import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget{
  String?hintText;
  Function(String)?onChanged;
  bool?obscureText;
  CustomTextField({required this.hintText,this.onChanged,this.obscureText=false});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText!,
      validator: (value){
        if(value!.isEmpty){
          return 'please enter your $hintText';
        }
      },
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    );
  }
}