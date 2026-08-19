import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/widgets/build_app_bar.dart';
import 'package:e_commerce/core/widgets/custom_buttom.dart';
import 'package:e_commerce/feature/checkout/presentation/view/checkout_view.dart';
import 'package:e_commerce/feature/home/presentation/cubit/cart_cubit.dart';
import 'package:e_commerce/feature/home/presentation/cubit/cubit/cartitem_cubit.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/cart_header.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/crat_item_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartitemCubit(),
      child: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(height: kTopPadding),
                    buildAppBar(context, title: 'السلة', showbackbutton: false),
                    SizedBox(height: kTopPadding),
                    CartHeader(),

                    SizedBox(height: 12),
                    CardItemList(
                      cartItems: context
                          .watch<CartCubit>()
                          .cardEntity
                          .cardItems,
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: MediaQuery.sizeOf(context).height * 0.05,
                      child: BlocBuilder<CartitemCubit, CartitemState>(
                        builder: (context, state) {
                          return CustomButtom(
                            onPressed: () {
                              Navigator.pushNamed(context, CheckoutView.routeName);
                            },
                            text:
                                "الدفع${context.watch<CartCubit>().cardEntity.calculateTotalPrice()}",
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
