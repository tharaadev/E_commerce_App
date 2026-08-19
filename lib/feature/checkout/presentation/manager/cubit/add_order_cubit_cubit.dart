import 'package:bloc/bloc.dart';
import 'package:e_commerce/core/repo/order_repo/order_repo.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:meta/meta.dart';

part 'add_order_cubit_state.dart';

class AddOrderCubitCubit extends Cubit<AddOrderCubitState> {
  AddOrderCubitCubit(this.orderRepo) : super(AddOrderCubitInitial());

  final OrderRepo orderRepo;
  void addOrder({required OrderEntity order}) async {
    emit(AddOrderCubitLoading());
    final result = await orderRepo.addOrder(order);
    result.fold(
      (failure) => emit(AddOrderCubitFaluire(errMessage: failure.message)),
      (success) => emit(AddOrderCubitSuccess()),
    );
  }
}
