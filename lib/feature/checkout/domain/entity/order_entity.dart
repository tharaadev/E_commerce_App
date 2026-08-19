import 'package:e_commerce/feature/checkout/domain/entity/shiping_adress_Entity.dart';
import 'package:e_commerce/feature/home/domain/entities/cardEtity.dart';
import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';

class OrderEntity {
  final String uID;
  final CardEntity cardEntity;
  bool? payWithCash;
  ShippingAddressEntity shippingAddressEntity = ShippingAddressEntity();
  OrderEntity(this.cardEntity, {this.payWithCash, required this.uID});

  calculateShipingCost() {
    if (payWithCash!) {
      return 30;
    } else {
      return 0;
    }
  }

  calculateShipingDiscountCost() {
    return 0;
  }

  calculatepriceAfterShippinganddiscount() {
    return cardEntity.calculateTotalPrice() +
        calculateShipingCost() -
        calculateShipingDiscountCost();
  }
}
