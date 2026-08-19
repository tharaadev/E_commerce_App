part of 'cartitem_cubit.dart';

@immutable
sealed class CartitemState {}

final class CartitemInitial extends CartitemState {}
final class CartitemUpdated extends CartitemState {
  final CartItemEntity cardItemEntity;
  CartitemUpdated(this.cardItemEntity);
}