
import 'dart:ui';

import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/feature/auth/presentation/views/signup_view.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class DonntHaveWedjet extends StatelessWidget {
  const DonntHaveWedjet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(TextSpan(children: [
      TextSpan(
        // children: [],
       
        text:' لا تمتلك حساب ؟',
     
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
        Navigator.pushNamed(context, SignupView.routeName);
        },
           text:'قم بانشاء حساب',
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