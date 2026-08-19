
import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/custom_check_box.dart';
import 'package:flutter/material.dart';

class TermsAndCondition extends StatefulWidget {
  const TermsAndCondition({super.key, required this.onChanged});
final ValueChanged<bool> onChanged;
  @override
  State<TermsAndCondition> createState() => _TermsAndConditionState();
}

class _TermsAndConditionState extends State<TermsAndCondition> {
  bool isTermsAccepted =false;
  @override
  Widget build(BuildContext context) {
    return  Row(
        children: [
      CustomCheckBox(isChecked: isTermsAccepted, onchecked: (bool value) {
        isTermsAccepted =value;
       widget.onChanged(value);
        setState(() {
          
        });
        },),
      SizedBox(width: 16),
        Expanded(
        
          child: Text.rich(TextSpan(children: [
            TextSpan(
              text: 'من خلال انشاء حساب , فإنك توافق على ',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
              fontSize: 13,
              color:Color(0xFF949D9E)
              )
            ),
                TextSpan(
              text: 'الشروط والاحكام',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
              fontSize: 13,
              color:AppColor.lightPrimaryColor
              )
            ),
                 TextSpan(
              text: ' ',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
              fontSize: 13,
             
              )
            ),
                TextSpan(
              text: ' الخاصة ',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
              fontSize: 13,
              color:AppColor.lightPrimaryColor
              )
            ),
                  TextSpan(
              text: ' ',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
              fontSize: 13,
             
              )
            ),
                 TextSpan(
              text: 'بنا',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
              fontSize: 13,
              color:AppColor.lightPrimaryColor
              )
            ),
              
          ]),
          textAlign: TextAlign.right,),
        )
      ],);
  
  }
}