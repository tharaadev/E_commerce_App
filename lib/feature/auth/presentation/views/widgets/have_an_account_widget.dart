
import 'dart:ui';

import 'package:e_commerce/core/utlis/app_color.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HaveAnAccountWidget extends StatelessWidget {
  const HaveAnAccountWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(TextSpan(children: [
      TextSpan(
        // children: [],
       
        text:'تمتلك حساب بالفعل؟',
     
        style:TextStyle(
          color:AppColor.primaryColor,
          fontSize: 16,
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w600,
          height: 0.09
        ),
        
      ),
    
         TextSpan(
        text:'',
        style:TextStyle(
          color:Color(0xFF616A6B),
          fontSize: 16,
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w600,
          height: 0.09
        ),
        
      ),
         TextSpan(
           recognizer:TapGestureRecognizer()..onTap=(){
        Navigator.pop(context);
        },
           text:'تسجيل دخول',
        style:TextStyle(
          color:Color(0xFF949D9E),
          fontSize: 16,
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w600,
          height: 0.09
        ),
        
      )
    ]));
  }
}