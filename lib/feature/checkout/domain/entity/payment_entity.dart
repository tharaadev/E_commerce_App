import 'package:e_commerce/core/helper_function/get_currenct.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';

import '../../../../core/helper_function/get_currenct.dart';

class PaymentEntity {
  Amount? amount;
  String? description;
  ItemList? itemList;

  PaymentEntity({this.amount, this.description, this.itemList});
  factory PaymentEntity.fromEntity(OrderEntity entity) {
    return PaymentEntity(
      amount: Amount.fromEntity(entity),
      description: "payment description",
      itemList: ItemList.fromEntity(items: entity.cardEntity.cardItems),
    );
  }

  toJson() => {
    'amount': amount?.toJson(),
    'descreption': description,
    'item_list': itemList,
  };
}

class Amount {
  String? total;
  String? currency;
  Details? details;

  Amount({this.total, this.currency, this.details});

  // Amount.fromJson(Map<String, dynamic> json) {
  //   total = json['total'];
  //   currency = json['currency'];
  //   details = json['details'] != null
  //       ? new Details.fromJson(json['details'])
  //       : null;
  // }

  factory Amount.fromEntity(OrderEntity orderEntity) {
    return Amount(
      total: orderEntity.calculatepriceAfterShippinganddiscount().toString(),
      currency: getcurrency(),
      details: Details.fromEntity(orderEntity),
    );
  }
  toJson() => {
    'total': total,
    'currency': currency,
    'details': details!.toJson(),
  };
}

class Details {
  String? subtotal;
  String? shipping;
  int? shippingDiscount;

  Details({this.subtotal, this.shipping, this.shippingDiscount});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['subtotal'] = this.subtotal;
    data['shipping'] = this.shipping;
    data['shipping_discount'] = this.shippingDiscount;
    return data;
  }

  factory Details.fromEntity(OrderEntity orderEntity) {
    return Details(
      subtotal: orderEntity.cardEntity.calculateTotalPrice().toString(),
      shipping: orderEntity.calculateShipingCost().toString(),
      shippingDiscount: orderEntity.calculateShipingDiscountCost(),
    );
  }
}

class ItemList {
  List<Items>? items;

  ItemList({this.items});
  factory ItemList.fromEntity({required List<CartItemEntity> items}) {
    return ItemList(items: items.map((e) => Items.fromEntity(e)).toList());
  }
  Map<String, dynamic> toJson() => {
    'items': items!.map((v) => v.toJson()).toList(),
  };
}

class Items {
  String? name;
  int? quantity;
  String? price;
  String? currency;

  Items({this.name, this.quantity, this.price, this.currency});

  factory Items.fromEntity(CartItemEntity item) {
    return Items(
      name: item.addProductInputEntity.name,
      quantity: item.count,
      currency: getcurrency(),
      price: item.addProductInputEntity.price.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['quantity'] = this.quantity;
    data['price'] = this.price;
    data['currency'] = this.currency;
    return data;
  }
}
