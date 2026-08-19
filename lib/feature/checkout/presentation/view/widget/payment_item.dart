import 'package:e_commerce/core/utlis/app_decoration.dart';
import 'package:flutter/material.dart';

class PaymentItem extends StatelessWidget {
  const PaymentItem({super.key, required this.title, required this.child});
final String title;
final Widget child;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(title,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700
      ),),
      const SizedBox(height: 8,),
      Container(
        decoration: AppDecoration.greyBoxDecoration,
        child: child,
      )
    ],);
  }
}