import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:flutter/material.dart';

class CustomCheckBox extends StatelessWidget {
  const CustomCheckBox({super.key, required this.isChecked, required this.onchecked});
final bool isChecked;
final ValueChanged<bool> onchecked;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onchecked(!isChecked);
      },
      child: AnimatedContainer(
        width:24,
        height: 24,
        duration: Duration(milliseconds: 300),
        decoration: ShapeDecoration(
          color:isChecked?AppColor.primaryColor: Colors.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(color:isChecked?Colors.transparent: Colors.white,
            width: 1.5),
            borderRadius: BorderRadius.circular(8)
          )),
          child:isChecked? Padding(
            padding: const EdgeInsets.all(2.0),
            child: Icon(Icons.check,color:Colors.white,size:16),
          ):SizedBox(),
          
          ),
    );
  }
}