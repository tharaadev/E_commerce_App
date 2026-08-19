import 'package:e_commerce/feature/checkout/presentation/view/widget/order_summery_widget.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/payment_item.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/shappingSectionWidget.dart';
import 'package:flutter/material.dart';

class PaymentSection extends StatelessWidget {
  const PaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OrdersummeryWidget(),
        SizedBox(height: 16),
        ShappingSectionWidget(),
      ],
    );
  }
}
