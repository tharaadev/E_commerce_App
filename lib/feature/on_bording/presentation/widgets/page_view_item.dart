
import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/services/shared_prefrences_singlton.dart';
import 'package:e_commerce/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class PageViewItem extends StatelessWidget {
 
   final String backgroundImage ,image;
   final String subtitle;
   final Widget title; 
   final bool isvisible;
  const PageViewItem({super.key, required this.image, required this.backgroundImage, required this.subtitle, required this.title, required this.isvisible});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
   SizedBox(
    width: double.infinity,
    height:MediaQuery.of(context).size.height *0.5,
    child:Stack(children: [
      Positioned.fill(
        child:SvgPicture.asset(backgroundImage,fit: BoxFit.fill)
      ),
      Positioned(
        bottom:0,
        left:0,
        right:0,
        child:SvgPicture.asset(image) ),
         Visibility(
          visible: isvisible,
           child: GestureDetector(
            onTap: (){
                  SharedPrefrencesSinglton.setBool(kisOnBoardingViewSeen, true);
            },
             child: Padding(
               padding: const EdgeInsets.all(16),
               child:Text( AppLocalizations.of(context)!.ghy,
               style: TextStyle(
                 fontWeight: FontWeight.normal,
                 fontSize: 13,
                 color: Color(0xFF949D9E) 
               ),)
             ),
           ),
         )
    ],)
   ),
    SizedBox(height: 50),
   title,
     SizedBox(height: 24),
   Padding(
     padding: const EdgeInsets.symmetric(horizontal: 37),
     child: Text(subtitle,textAlign: TextAlign.center,
     style:TextStyle(
        fontWeight: FontWeight.w600,
    fontSize: 16,
    color:Color(0xFF4E5456)
     )),
   ),
    ],);
  }
}