import 'package:e_commerce/feature/checkout/presentation/view/widget/address_inout_section.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/checkout_step.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/payment_section.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/shiping_section.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Steppageview extends StatelessWidget {
  const Steppageview({
    super.key,
    required this.pageController,
    required this.formState,
    required this.valueListenable,
  });

  final PageController pageController;
  final GlobalKey<FormState> formState;
  final ValueListenable<AutovalidateMode> valueListenable;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: PageView.builder(
        controller: pageController,
        physics: NeverScrollableScrollPhysics(),
        itemCount: getpages().length,
        itemBuilder: (context, index) {
          return getpages()[index];
        },
      ),
    );
  }

  List<Widget> getpages() {
    return [
      ShipingSection(),
      AddressInoutSection(
        formState: formState,
        valueListenable: valueListenable,
      ),
      PaymentSection(),
      SizedBox(),
    ];
  }
}
