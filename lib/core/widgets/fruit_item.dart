import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/feature/home/presentation/cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FruitItem extends StatelessWidget {
  const FruitItem({super.key, required this.productInputEntity});
final AddProductInputEntity productInputEntity;
  @override
  Widget build(BuildContext context) {
    return Container(
      width:163,
      height: 214,
      decoration: ShapeDecoration(
        color:Color(0xFFF3F5F7),
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(4)
      )),
      child: Stack(
        children: [
          Positioned(
            top:0,
            right: 0,
            child: IconButton(onPressed: (){}, icon: Icon(Icons.favorite_outline))),
            Positioned.fill(child: Column(
              children: [const SizedBox(height: 20,),
           productInputEntity.imageUrl != null ?  Flexible(child: Image.asset('assets/images/')):
           Container(height: 100,
           width: 100,
           color:Colors.grey),
              SizedBox(height: 24,),
              ListTile(
                title:Text('بطيخ',textAlign: TextAlign.right,
                style: TextStyle(  fontWeight: FontWeight.w600,
    fontSize: 16,),),
    subtitle: Text.rich(
      TextSpan(children: [
        TextSpan(
          text:"30 جنية",style: TextStyle(
            color:AppColor.secondaryColor,
            fontWeight: FontWeight.bold,
             fontSize: 13,
          ),
        ),
           TextSpan(
          text:"/",style: TextStyle(
            color:AppColor.lightsecondaryColor,
            fontWeight: FontWeight.bold,
             fontSize: 13,
          ),
        ),

         TextSpan(
          text:" ",style: TextStyle(
            color:AppColor.secondaryColor,
            fontWeight: FontWeight.w600,
    fontSize: 13,
          ),
        ),
         TextSpan(
          text:" الكيلو ",style: TextStyle(
            color:AppColor.lightsecondaryColor,
            fontWeight: FontWeight.w600,
    fontSize: 13,
          ),
        ),
        
      ])
    ),
    trailing:       GestureDetector(
      onTap: (){context.read<CartCubit>().addProducts(productInputEntity);},
      child: CircleAvatar(
                  backgroundColor: AppColor.primaryColor,
                  child: Icon(Icons.add,color: Colors.white,),
      
                ),
    ),
              ),

              /////////
        
              ],
            ))
        ],
      ),
    );
  }
}