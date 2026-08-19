import 'package:e_commerce/feature/best_selling_fruits/presentation/views/best_selling_view.dart';
import 'package:flutter/material.dart';

class BestSellingHeader extends StatelessWidget {
  const BestSellingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, BestSellingView.routeName);
      },
      child: Row(children: [
        Text('الأكثر مبيعا',
        textAlign: TextAlign.right,
        style: TextStyle(  fontWeight: FontWeight.bold,
      fontSize: 16,),),
      Spacer(),
      Text("المزيد ",textAlign: TextAlign.center,style: TextStyle(
          fontWeight: FontWeight.bold,
      fontSize: 16,
      color: Color(0xFF949D9E)
      ),)
      ],),
    );
  }
}