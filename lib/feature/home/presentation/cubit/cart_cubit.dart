import 'package:bloc/bloc.dart';
import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:e_commerce/feature/home/domain/entities/cardEtity.dart';
import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  CardEntity cardEntity=CardEntity(cardItems: []);
  void addProducts(AddProductInputEntity productEntity){
    bool isProductExits =cardEntity.isExits(productEntity);
    var carditems=cardEntity.getCardItem(productEntity);
    if(isProductExits){
carditems.increaseCunt();
    }else{
    
        cardEntity.addCartItem(carditems );
    }
  
    emit(CartItemAded());
  }

  void deletCartItem(CartItemEntity cartItemEntity){
    cardEntity.removeCaertItem(cartItemEntity);
    emit(CartItemRemoved());
  }
}
