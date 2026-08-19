import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/core/utlis/app_text_styles.dart';
import 'package:flutter/material.dart';

class ShipingItem extends StatelessWidget {
  const ShipingItem({Key? key, required this.title,
   required this.subtitle, required this.price, required this.isSelected, required this.ontap}) : super(key: key);
  final String title,subtitle,price;
  final bool isSelected;
  final VoidCallback ontap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
      clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
          
          color: Colors.grey,
          shape: RoundedRectangleBorder(
            side: BorderSide(
      color: isSelected? AppColor.primaryColor: Colors.transparent
            ),
            borderRadius: BorderRadiusGeometry.circular(4)),
          
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: ShapeDecoration(
                
                shape: OvalBorder(
                  side: BorderSide(width: 1,color: Colors.grey)
                )
              ),
              child:   Container(
              width: 18,
              height: 18,
              decoration: ShapeDecoration(
                
                shape: OvalBorder(),
                color:AppColor.primaryColor
             
              ),
            ),
            ),
            SizedBox(width: 10,),
            Column(children: [
              Text(title,style: TextStyle(fontSize: 14),),
              SizedBox(height: 6,),
              Text(subtitle,style: TextStyle(fontSize: 13),),
      
            ],),
            Spacer(),
            Center(child: Text(price))
          ],
        ),
      ),
    );
  }
}