import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class InActiveItem extends StatelessWidget{
  final String image;
  const InActiveItem({super.key, required this.image});

  
  @override
  Widget build(BuildContext context) {
   return Container(
    color:Colors.transparent,
    child: SvgPicture.asset(image));
  }

}