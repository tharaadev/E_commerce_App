import 'package:e_commerce/feature/checkout/presentation/view/widget/payment_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShappingSectionWidget extends StatelessWidget {
  const ShappingSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

////////////*
class ShippingAddressWidget extends StatelessWidget {
  const ShippingAddressWidget({super.key, required this.pageController});

  final PageController pageController;
  @override
  Widget build(BuildContext context) {
    return PaymentItem(
      title: 'عنوان التوصيل',
      child: Row(
        children: [
          const SizedBox(width: 8),
          Text(
            // ' ${context.read<OrderInputEntity>().shippingAddressEntity}',
            '  123 شارع التحرير - القاهرة',
            textAlign: TextAlign.right,
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              pageController.animateToPage(
                1,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeIn,
              );
            },
            child: SizedBox(
              child: Row(children: [const SizedBox(width: 4), Text('تعديل')]),
            ),
          ),
        ],
      ),
    );
  }
}
