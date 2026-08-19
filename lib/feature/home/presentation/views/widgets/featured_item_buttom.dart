import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:flutter/material.dart';

class FeaturedItemButtom extends StatelessWidget {
  final void Function()? onPressed;
  const FeaturedItemButtom({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
    
      height: 32,
      child: TextButton(
        style:TextButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(4)
          )
        ),
        onPressed: onPressed,
        child:Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: FittedBox(
            child: Text('تسوق الأن', style:TextStyle(color: AppColor.primaryColor,
              fontWeight: FontWeight.bold,
               fontSize: 16,
            
            ),),
          ),
        )
      ),
    );
  }
}
