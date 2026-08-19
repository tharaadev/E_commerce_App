import 'package:bloc/bloc.dart';
import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';
import 'package:meta/meta.dart';

part 'cartitem_state.dart';

class CartitemCubit extends Cubit<CartitemState> {
  CartitemCubit() : super(CartitemInitial());
  void updateCartItem(CartItemEntity cartItemEntity){
    emit(CartitemUpdated(cartItemEntity));
  }
}
