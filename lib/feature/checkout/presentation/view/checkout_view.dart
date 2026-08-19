import 'package:e_commerce/core/helper_function/get_user.dart';
import 'package:e_commerce/core/repo/order_repo/order_repo.dart';
import 'package:e_commerce/core/services/get_it_service.dart';
import 'package:e_commerce/core/widgets/build_app_bar.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:e_commerce/feature/checkout/presentation/manager/cubit/add_order_cubit_cubit.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/add_order_cubit_bloc_builer.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/checkout_view_body.dart';
import 'package:e_commerce/feature/home/domain/entities/cardEtity.dart';
import 'package:e_commerce/feature/home/domain/entities/cart_item_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key, required this.carditems});
  static const routeName = 'checkout';
  final CardEntity carditems;

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  late OrderEntity orderEntity;
  @override
  void initState() {
    super.initState();
    orderEntity = OrderEntity(uID: getUser().uId, widget.carditems);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddOrderCubitCubit(getIt.get<OrderRepo>()),
      child: Scaffold(
        appBar: buildAppBar(context, title: "الدفع"),
        body: Provider.value(
          value: orderEntity,
          child: AddOrderCubitBlocBuilder(child: CheckoutViewBody()),
        ),
      ),
    );
  }
}
