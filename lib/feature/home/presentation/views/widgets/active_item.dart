import 'dart:ui';

import 'package:e_commerce/core/utlis/app_color.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ActiveItem extends StatelessWidget{
  final String image;
  final String text;
  const ActiveItem({super.key, required this.image, required this.text});

  
  @override
  Widget build(BuildContext context) {
   return Center(
     child: Container(
       padding: EdgeInsets.only(left: 16),
      decoration:ShapeDecoration(
        color:Color(0xFFEEEEEE),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30),
        )),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
          Container(
            width: 30,
            height: 30,
            decoration: ShapeDecoration(
              color:Color(0xFF1B5E37),
              shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(30),
        )
            ),
            child: Center(child: SvgPicture.asset(image)),
          ),
          SizedBox(width: 4,),
          Text(text,
          style: TextStyle(
            color:AppColor.primaryColor,
            fontWeight: FontWeight.w600,
         fontSize: 11,
          ),)
        ],),
     ),
   );
  }

}

