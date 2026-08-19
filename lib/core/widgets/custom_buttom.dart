import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
final VoidCallback onPressed;
final String text;
  const CustomButtom({super.key, required this.onPressed, required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:double.infinity ,
      height: 54,
      child: TextButton(
        style:TextButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16)
          )
        ),
        onPressed: onPressed,
        child:Text(text, style:TextStyle(color: Colors.white,
          fontWeight: FontWeight.bold,
           fontSize: 16,
        
        ),)
      ),
    );
  }
}