import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';

class CardEntity {
  final List<CartItemEntity>cardItems;

  CardEntity({required this.cardItems});
  addCartItem(CartItemEntity cartItemEntity){
    cardItems.add(cartItemEntity);
  }
removeCaertItem(CartItemEntity cartItemEntity){
    cardItems.remove(cartItemEntity);
  } 
  double calculateTotalPrice(){
    double totalPrice =0;
    for(var cartItem in cardItems){
      totalPrice += cartItem.calculateTotalPrice();
    }
    return totalPrice;
  }
  bool isExits(AddProductInputEntity product){
    for(var cartItem in cardItems){
      if(cartItem.addProductInputEntity ==product){
        return true;
      }
    }
    return false;
  }

  CartItemEntity getCardItem(AddProductInputEntity product){
    for(var carItem in cardItems){
 if(carItem.addProductInputEntity ==product){
        return carItem;
      }
    }

    return CartItemEntity(addProductInputEntity: product,count :1);
  }
}