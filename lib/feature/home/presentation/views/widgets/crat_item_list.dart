import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/card_item.dart';
import 'package:flutter/material.dart';

class CardItemList extends StatelessWidget {
  const CardItemList({super.key, required this.cartItems});
final List<CartItemEntity> cartItems;
  @override
  Widget build(BuildContext context) {
    return SliverList.separated(itemBuilder: (context, index) => 
    CardItem(cardItemEntity: cartItems[index]),
    itemCount: cartItems.length,
     separatorBuilder: (context, index) => Divider(
      height: 22,
      color: Colors.grey,));
    
  }
}