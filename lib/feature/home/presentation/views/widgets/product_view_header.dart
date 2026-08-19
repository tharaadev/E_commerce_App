
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProductViewHeader extends StatelessWidget {
  const ProductViewHeader({super.key, required this.productLenght});
final int  productLenght;
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text('   $productLenght نتائج ',
      textAlign: TextAlign.right,
      style: TextStyle(  fontWeight: FontWeight.bold,
    fontSize: 16,),),
    Spacer(),
    Container(
      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
      decoration: ShapeDecoration(
        color: Colors.grey[200],
       shape: RoundedRectangleBorder(side: BorderSide(width: 1,color: Colors.grey))
      ),
      child: SvgPicture.asset('assets/icons/filter.svg'))
    
    ],);

 
  }
}