import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  String text;
  Color backGroundColor;
  Color forGroundColor;
  VoidCallback? onPressed;
  CustomElevatedButton({required this.backGroundColor,required this.forGroundColor,required this.text,this.onPressed,});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child:
      Text(text,
          style: TextStyle(fontSize: 16)),
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: Color(0xff1877F2)
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: EdgeInsets.all(16),
        backgroundColor: backGroundColor,
        foregroundColor: forGroundColor,
      ),
    );

  }
}
