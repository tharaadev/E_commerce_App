import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
     
    
      keyboardType: TextInputType.text,
      decoration:InputDecoration(
         prefixIcon: SizedBox(
             width: 20,
          child: Center(child: SvgPicture.asset('assets/images/search.svg'))),
        suffixIcon: Container(
          width: 20,
          child: Center(child: SvgPicture.asset('assets/images/filter.svg'))),
        hintText: 'ابحث عن ....',
        hintStyle: TextStyle(
     fontWeight: FontWeight.w600,
    fontSize: 13,
    color:Color(0xFF949D9E)
        ),
        filled: true,
        fillColor:Colors.white,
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
    color:Colors.white
  )
 );
}
 