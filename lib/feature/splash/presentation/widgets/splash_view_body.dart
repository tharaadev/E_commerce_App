import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/services/firebase_auth_service.dart';
import 'package:e_commerce/core/services/shared_prefrences_singlton.dart';
import 'package:e_commerce/feature/auth/presentation/views/signin_view.dart';
import 'package:e_commerce/feature/home/presentation/views/main_view.dart';
import 'package:e_commerce/feature/on_bording/presentation/views/on_bording_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
@override
 void initState() {
  excuteNavigation();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
         crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
      
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
      
        children: [
          SvgPicture.asset("assets/images/plant.svg"),
        ],
      ),
          SvgPicture.asset("assets/images/icon.svg"),
           
                  SvgPicture.asset("assets/images/btn.svg",fit: BoxFit.fill,),
                
      ],),
    );
  }


void excuteNavigation(){
  bool isOnBoardingViewSeen=SharedPrefrencesSinglton.getBool(kisOnBoardingViewSeen);
  Future.delayed(Duration(seconds: 3),(){
    if(isOnBoardingViewSeen){
      var isLoggedIn=FirebaseAuthService().isLoggedIn();
      if(isLoggedIn){
        Navigator.pushReplacementNamed( context,MainView.routeName);
      }else{
Navigator.pushReplacementNamed( context,SigninView.routeName);
      }

    }else{
      Navigator.pushReplacementNamed( context,OnBordingView.routeName);
    }

  });
}}