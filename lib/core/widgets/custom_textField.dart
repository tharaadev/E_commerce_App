import 'package:flutter/material.dart';

class CustomTextFormfield extends StatelessWidget {
  final String hintText;
  final TextInputType textInputType;
  final Widget? icon;
  final bool obscureText;
 final  void Function(String?)? onSaved;
 const CustomTextFormfield({super.key,  required this.onSaved,
  required this.hintText, required this.textInputType, this.icon,  this.obscureText= false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      onSaved:onSaved ,
      validator: (value) {
        if(value == null || value.isEmpty){
          return 'هذا الحقل مطلوب';
        }
        return null;
      },
      keyboardType: textInputType,
      decoration:InputDecoration(
        suffixIcon: icon,
        hintText: hintText,
        hintStyle: TextStyle(
             fontWeight: FontWeight.bold,
    fontSize: 13,
    color:Color(0xFF949D9E)
        ),
        filled: true,
        fillColor:Color(0xFFF9FAFA),
        enabledBorder: buildBorder(),
        focusedBorder: buildBorder(),
      )
    );
  }
}
 OutlineInputBorder buildBorder(){
 return OutlineInputBorder(
  borderRadius: BorderRadius.circular(4),
  borderSide: BorderSide(
    width: 1,
    color:Color(0xFFE6E9E9)
  )
 );
}