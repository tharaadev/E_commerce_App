import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/core/repo/order_repo/order_repo.dart';
import 'package:e_commerce/core/services/data_service.dart';
import 'package:e_commerce/core/services/firestore_service.dart';
import 'package:e_commerce/core/utlis/backend_endpoint.dart';
import 'package:e_commerce/feature/checkout/data/model/order_model.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';

class OrderRepoimpl implements OrderRepo {
  final DatabaseService fireStoreService;

  OrderRepoimpl({required this.fireStoreService});
  @override
  Future<Either<Failure, void>> addOrder(OrderEntity orderEntity) async {
    try {
      await fireStoreService.addData(
        path: BackendEndpoint.addOrder,
        data: OrderModel.fromEntity(orderEntity).toJson(),
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
