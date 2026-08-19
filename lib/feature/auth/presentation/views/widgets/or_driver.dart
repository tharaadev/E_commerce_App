import 'package:flutter/material.dart';

class OrDriver extends StatelessWidget {
  const OrDriver({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(child: Divider(
        color:Color(0xFFDCDEDE)
      )),
      SizedBox(width: 16),
      Text("او",
      textAlign: TextAlign.center,
      style: TextStyle(
        color:Color(0xFF0C0D0D),
        fontSize: 18,
        fontFamily: 'Cairo',
        fontWeight: FontWeight.w600,
        height: 0.09
      ),),
         SizedBox(width: 18),
       Expanded(child: Divider(
        color:Color(0xFFDCDEDE)
      ))
    ],);
  }
}