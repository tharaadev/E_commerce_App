import 'package:e_commerce/core/widgets/notification_widget.dart';
import 'package:flutter/material.dart';

AppBar buildAppBar(context,{required String title, bool showbackbutton = true}){
  return  AppBar(
        actions: [Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: NotificationWidget(),
        )],
           leading: Visibility(
             visible: showbackbutton,
             child: GestureDetector(
              onTap:(){
             Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back_ios_new)),
           ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation:0,
        title:    Text(title,
        textAlign: TextAlign.center,
        style: TextStyle(  fontWeight: FontWeight.bold,
      fontSize: 19,),),
      );
}