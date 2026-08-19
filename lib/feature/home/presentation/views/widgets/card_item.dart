import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';
import 'package:e_commerce/feature/home/presentation/cubit/cart_cubit.dart';
import 'package:e_commerce/feature/home/presentation/cubit/cubit/cartitem_cubit.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/card_item_action_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CardItem extends StatelessWidget {
  CardItem({super.key, required this.cardItemEntity});
  final CartItemEntity cardItemEntity;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartitemCubit,CartitemState>(
      buildWhen: (previous, current) {
        if(current is CartitemUpdated){
          return current.cardItemEntity == cardItemEntity;
        }
        return false;
      },
      builder: (context, state) {
        return Row(
          children: [
            Container(
              height: 92,
              width: 73,
              decoration: BoxDecoration(color: Colors.white),
              child: Image.network(
                cardItemEntity.addProductInputEntity.imageUrl!,
              ),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        cardItemEntity.addProductInputEntity.name,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {
                          context.read<CartCubit>().deletCartItem(
                            cardItemEntity,
                          );
                        },
                        icon: Icon(Icons.delete),
                      ),
                    ],
                  ),
                  Text(
                    "${cardItemEntity.calculateTotalOldWight()}",
                    style: TextStyle(
                      color: Color(0xFFF4A91F),
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      CardItemActionButton(cardItemEntity: cardItemEntity),
                      Spacer(),
                      Text(
                        "${cardItemEntity.calculateTotalPrice()} جنيه",
                        style: TextStyle(
                          color: Colors.orangeAccent,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
