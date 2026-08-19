import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialLoginButton extends StatelessWidget {
  final String title;
  final String image;
  final VoidCallback onpressed;

  const SocialLoginButton({super.key, required this.title, required this.image, required this.onpressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: TextButton(onPressed: (){},
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Color(0xFFDCDEDE),width: 1),
          borderRadius: BorderRadius.circular(16)
        )
      ),child: ListTile(
        visualDensity: VisualDensity(vertical: VisualDensity.minimumDensity),      
       leading: SvgPicture.asset(image),
      

       title: Text(title,style: TextStyle(
        // color: Color(0xFF0C0D0D),
        fontSize: 16,
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w600,
        // height: 0.09,
      
       ),))),
    );
  }
}