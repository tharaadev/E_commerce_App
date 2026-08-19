import 'package:e_commerce/core/widgets/custom_progress_hud.dart';
import 'package:e_commerce/feature/checkout/presentation/manager/cubit/add_order_cubit_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddOrderCubitBlocBuilder extends StatelessWidget {
  final Widget child;
  const AddOrderCubitBlocBuilder({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddOrderCubitCubit, AddOrderCubitState>(
      listener: (context, state) {
        if (state is AddOrderCubitFaluire) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
        if (state is AddOrderCubitSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("تم العملية بنجاح")));
        }
      },
      builder: (context, state) {
        return CustomProgressHud(
          isLoading: state is AddOrderCubitLoading,
          child: child,
        );
      },
    );
  }
}
