
import 'package:e_commerce/feature/home/presentation/views/main_view.dart';
import 'package:flutter/material.dart';

AppBar buildAppBar(BuildContext context, { required String title}){
  return  AppBar(
    backgroundColor: Colors.white,
          leading: GestureDetector(
            onTap:(){
           Navigator.pushNamed(context, MainView.routeName);
            },
            child: Icon(Icons.arrow_back_ios_new)),
        centerTitle: true,
        title:  Text(title,textAlign: TextAlign.center,
        style: TextStyle(
          color:Color(0xFF0C0D0D),
          fontSize: 19,
          fontFamily: 'Cairo',
          fontWeight: FontWeight.w700
        ),),
      );
}