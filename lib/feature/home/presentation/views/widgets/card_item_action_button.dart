import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';
import 'package:e_commerce/feature/home/presentation/cubit/cubit/cartitem_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CardItemActionButton extends StatelessWidget {
  const CardItemActionButton({super.key, required this.cardItemEntity});
final CartItemEntity cardItemEntity;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CardActionContainer(icon: Icons.add, color: Colors.green, onpressed: (){
          cardItemEntity.increaseCunt();
          context.read<CartitemCubit>().updateCartItem(cardItemEntity);
        }),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('${cardItemEntity.count}'),
        ),
        CardActionContainer(icon: Icons.remove, color: Colors.grey, onpressed: (){
          cardItemEntity.decreaseCount();
          context.read<CartitemCubit>().updateCartItem(cardItemEntity);
        }),
      ],
    );
  }
}


class CardActionContainer extends StatelessWidget {
  const CardActionContainer({super.key, required this.icon, required this.color, required this.onpressed});
final IconData icon;
final Color color;
final VoidCallback onpressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        decoration: ShapeDecoration(
          color: color,
          shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(100),
       
        )),
        child: Icon(icon),
      ),
    );
  }
}