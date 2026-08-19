import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:flutter/material.dart';

class ActiveStepItem extends StatelessWidget {
  const ActiveStepItem({super.key, required this.text});
final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 11.5,
          backgroundColor: AppColor.primaryColor,
          child: Icon(Icons.check,color: Colors.white,size: 17,),
        ),
        SizedBox(width: 5,),
        Text(text,style: TextStyle(
          fontSize: 13,color: AppColor.primaryColor
        ),)
      ],
    );
  }
}