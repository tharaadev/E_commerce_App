import 'package:e_commerce/feature/home/presentation/cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 20) ,
      child: Center(
        child: Text('لديك ${context.watch<CartCubit>().cardEntity.cardItems.length} منتجات في سلة التسوق',
        style: TextStyle(          fontSize: 13,
          fontWeight: FontWeight.w400,
          color:Colors.green
        ),),
      ),
    );
  }
}