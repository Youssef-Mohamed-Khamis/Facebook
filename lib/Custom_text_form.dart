import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  String hintText;
  IconData? suffixIcon;
  CustomTextFormField({required this.hintText,this.suffixIcon});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        suffixIcon: Icon(suffixIcon),
        fillColor: Color(0xffd6dff1),
        filled: true,
        hintText: hintText,
        hintStyle: TextStyle(
            color: Color(0xff898F9C)
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Color(0xff898F9C),
            )
        ),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
              color: Color(0xff898F9C),
            )
        ),
      ),
    );
  }
}
