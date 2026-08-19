import 'package:e_commerce/feature/auth/presentation/views/signin_view.dart';
import 'package:e_commerce/feature/auth/presentation/views/signup_view.dart';
import 'package:e_commerce/feature/best_selling_fruits/presentation/views/best_selling_view.dart';
import 'package:e_commerce/feature/checkout/presentation/view/checkout_view.dart';
import 'package:e_commerce/feature/home/domain/entities/cardEtity.dart';
import 'package:e_commerce/feature/home/presentation/views/main_view.dart';
import 'package:e_commerce/feature/on_bording/presentation/views/on_bording_view.dart';
import 'package:e_commerce/feature/splash/presentation/views/splash_view.dart';
import 'package:flutter/material.dart';

Route<dynamic>? onGenerateRoute(RouteSettings settings){
   switch(settings.name){
    case SplashView.routeName:
    return MaterialPageRoute(builder: (context)=> SplashView());
      case CheckoutView.routeName:
    return MaterialPageRoute(builder: (context)=> CheckoutView(carditems:
     settings.arguments as CardEntity));
       case SignupView.routeName:
    return MaterialPageRoute(builder: (context)=> SignupView());
     case SigninView.routeName:
    return MaterialPageRoute(builder: (context)=> SigninView());
     case OnBordingView.routeName:
    return MaterialPageRoute(builder: (context)=> OnBordingView());

       case MainView.routeName:
    return MaterialPageRoute(builder: (context)=> MainView());

    
       case BestSellingView.routeName:
    return MaterialPageRoute(builder: (context)=> BestSellingView());
    default :
    return MaterialPageRoute(builder: (context)=> SplashView());

   }
}