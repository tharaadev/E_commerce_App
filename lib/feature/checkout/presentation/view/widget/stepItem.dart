import 'package:e_commerce/feature/checkout/presentation/view/widget/active_step_item.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/inactive_step_item.dart';
import 'package:flutter/material.dart';

class Stepitem extends StatelessWidget {
  const Stepitem({super.key, 
  required this.index, required this.text, required this.isActive});
final String index,text;
final bool isActive;
  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstChild: InActiveStepItem(index: index, text: text),
      secondChild: ActiveStepItem(text: text),
      crossFadeState:  isActive? CrossFadeState.showSecond: CrossFadeState.showFirst,
      duration: Duration(microseconds: 300),
    );
  }
}