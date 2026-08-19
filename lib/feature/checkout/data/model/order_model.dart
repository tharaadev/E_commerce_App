import 'package:e_commerce/core/modle/add_products_input_models.dart';
import 'package:e_commerce/feature/checkout/data/model/oreder_product_modle.dart';
import 'package:e_commerce/feature/checkout/data/model/shippongAddressModel.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:e_commerce/feature/checkout/domain/entity/shiping_adress_Entity.dart';

class OrderModel {
  final double totalPrice;
  final String uId;
  final Shippongaddressmodel shippingAddressModel;
  final List<OrderProductModel> orderProducts;
  final String paymentMethod;
  final String orderId;
  OrderModel({
    required this.totalPrice,
    required this.uId,
    required this.orderId,
    required this.shippingAddressModel,
    required this.orderProducts,
    required this.paymentMethod,
  });

  factory OrderModel.fromEntity(OrderEntity orderEntity) {
    return OrderModel(
      orderId: orderEntity.uID,
      totalPrice: orderEntity.cardEntity.calculateTotalPrice(),
      uId: orderEntity.uID,
      shippingAddressModel: Shippongaddressmodel.fromEntity(
        orderEntity.shippingAddressEntity,
      ),
      orderProducts: orderEntity.cardEntity.cardItems
          .map((e) => OrderProductModel.fromEntity(cardItemEntity: e))
          .toList(),
      paymentMethod: orderEntity.payWithCash! ? 'Cash' : 'Paypal',
    );
  }
  toJson() => {
    // 'orderId': orderId,
    'totalPrice': totalPrice,
    'uId': uId,
    'status': 'pending',
    'date': DateTime.now().toString(),
    'shippingAddressModel': shippingAddressModel.toJson(),
    'orderProducts': orderProducts.map((e) => e.toJson()).toList(),
    'paymentMethod': paymentMethod,
  };
}
