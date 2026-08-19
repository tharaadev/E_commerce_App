import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/core/widgets/custom_buttom.dart';
import 'package:e_commerce/feature/auth/presentation/views/signin_view.dart';
import 'package:e_commerce/feature/on_bording/presentation/widgets/onboarding_page_view.dart';
import 'package:flutter/material.dart';
import 'package:dots_indicator/dots_indicator.dart';
class OnboardingViewBody extends StatelessWidget {
  const OnboardingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(children: [
        Expanded(child: OnboardingPageView()),
     DotsIndicator(dotsCount: 2,
     decorator: DotsDecorator(
      activeColor: AppColor.primaryColor,
      color:AppColor.primaryColor.withBlue(2)
     ),),
      SizedBox(height: 29,),  
      Visibility(
      
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHorizentelPadding),
          child: CustomButtom(onPressed: (){
        
            Navigator.of(context).popAndPushNamed(SigninView.routeName);
          }, text: "ابدأ الان"),
        ),
      ),
    
            SizedBox(height: 43,),
      ]),
    );
  }
}