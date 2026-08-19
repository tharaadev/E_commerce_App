import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/payment_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersummeryWidget extends StatelessWidget {
  const OrdersummeryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PaymentItem(
      title: "ملخص الطلب",
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "المجموع الفرعي",
                style: TextStyle(fontSize: 13, color: Colors.green),
              ),
              Spacer(),
              Text(
                " ${context.read<OrderEntity>().cardEntity.calculateTotalPrice()}  جنيه",
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                " التوصيل",
                style: TextStyle(fontSize: 13, color: Colors.green),
              ),
              Spacer(),
              Text("150  جنيه", style: TextStyle(fontSize: 15)),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                " الكلي",
                style: TextStyle(fontSize: 13, color: Colors.green),
              ),
              Spacer(),
              Text(
                "${context.read<OrderEntity>().cardEntity.calculateTotalPrice() + 30}  جنيه",
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
