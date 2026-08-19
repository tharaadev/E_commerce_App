import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';

abstract class OrderRepo {
  Future<Either<Failure, void>> addOrder(OrderEntity orderEntity);
}
