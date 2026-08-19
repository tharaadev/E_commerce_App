import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/core/helper_function/build_error_bar.dart';
import 'package:e_commerce/core/widgets/custom_AppBar.dart';
import 'package:e_commerce/core/widgets/custom_buttom.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:e_commerce/feature/checkout/domain/entity/payment_entity.dart';
import 'package:e_commerce/feature/checkout/presentation/manager/cubit/add_order_cubit_cubit.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/checkout_step.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/step_page_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';

class CheckoutViewBody extends StatefulWidget {
  const CheckoutViewBody({super.key});

  @override
  State<CheckoutViewBody> createState() => _CheckoutViewBodyState();
}

class _CheckoutViewBodyState extends State<CheckoutViewBody> {
  late PageController pageController;
  int currentpageview = 0;
  final GlobalKey<FormState> _formState = GlobalKey();
  ValueNotifier<AutovalidateMode> autovalidateModeNotifier =
      ValueNotifier<AutovalidateMode>(AutovalidateMode.disabled);
  @override
  void initState() {
    pageController = PageController();
    pageController.addListener(() {
      setState(() {
        currentpageview = pageController.page!.toInt();
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    autovalidateModeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(height: 20),
          CheckoutStep(
            currentpage: currentpageview,
            pageController: pageController,
          ),
          Expanded(
            child: Steppageview(
              pageController: pageController,
              valueListenable: autovalidateModeNotifier,
              formState: _formState,
            ),
          ),
          CustomButtom(
            onPressed: () {
              if (currentpageview == 0) {
                _shapingSectionValidation(context);
              } else if (currentpageview == 1) {
                _handelAddressValidation(context);
              } else {
                // var orderEntity = context.read<OrderEntity>();
                // context.read<AddOrderCubitCubit>().addOrder(order: orderEntity);
                _handelPayment(context);
              }
            },
            text: getNextButtomText(currentpageview),
          ),
          SizedBox(height: 32),
        ],
      ),
    );
  }

  void _shapingSectionValidation(BuildContext context) {
    if (context.read<OrderEntity>().payWithCash != null) {
      pageController.animateToPage(
        currentpageview + 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.bounceOut,
      );
    } else {
      buildErrorBar(context, "يرجى تحديد طريقة الدفع");
    }
  }

  void _handelAddressValidation(BuildContext context) {
    if (_formState.currentState!.validate()) {
      _formState.currentState!.save();
      pageController.animateToPage(
        currentpageview + 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.bounceOut,
      );
    } else {
      autovalidateModeNotifier.value = AutovalidateMode.always;
    }
  }

  String getNextButtomText(int currentpageIndex) {
    switch (currentpageIndex) {
      case 0:
        return "Next";
      case 1:
        return "Next";
      case 2:
        return "paypaal";
      default:
        return "next";
    }
  }

  void _handelPayment(BuildContext context) {
    var orderEntity = context.read<OrderEntity>();
    PaymentEntity paymentEntity = PaymentEntity.fromEntity(orderEntity);
    var ordercubit = context.read<AddOrderCubitCubit>();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context) => PaypalCheckoutView(
          sandboxMode: true,
          clientId: "",
          secretKey: "",
          transactions: [paymentEntity.toJson()],

          note: "Contact us for any questions on your order.",
          onSuccess: (Map params) async {
            print("onSuccess: $params");
            ordercubit.addOrder(order: orderEntity);
          },
          onError: (error) {
            print("onError: $error");
            Navigator.pop(context);
          },
          onCancel: () {
            print('cancelled:');
          },
        ),
      ),
    );
  }
}
