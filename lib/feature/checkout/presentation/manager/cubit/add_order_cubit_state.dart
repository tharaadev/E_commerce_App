part of 'add_order_cubit_cubit.dart';

@immutable
sealed class AddOrderCubitState {}

final class AddOrderCubitInitial extends AddOrderCubitState {}

final class AddOrderCubitLoading extends AddOrderCubitState {}

final class AddOrderCubitFaluire extends AddOrderCubitState {
  final String errMessage;

  AddOrderCubitFaluire({required this.errMessage});
}

final class AddOrderCubitSuccess extends AddOrderCubitState {}
