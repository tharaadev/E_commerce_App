import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:flutter/material.dart';

class InActiveStepItem extends StatelessWidget {
  const InActiveStepItem({super.key, required this.index, required this.text});
final String index;
final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 11.5,
          backgroundColor:Colors.grey,
          child: Text(text,style: TextStyle(
          fontSize: 12,color: AppColor.primaryColor
        ),)
       
        ),
        SizedBox(width: 5,),
        Text(text,style: TextStyle(
          fontSize: 12,color: AppColor.primaryColor
        ),)
      ],
    );
  }
}