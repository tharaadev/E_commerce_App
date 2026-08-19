import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/core/modle/add_products_input_models.dart';
import 'package:e_commerce/core/repo/products_repo/producte_repo.dart';
import 'package:e_commerce/core/services/data_service.dart';
import 'package:e_commerce/core/utlis/backend_endpoint.dart';

class ProductsRepoImpl  implements ProducteRepo{
  final DatabaseService databaseService;
  ProductsRepoImpl({required this.databaseService});
  @override
  Future<Either<Failure, List<AddProductInputEntity>>> getAllProducts()async {
    try{
var data= databaseService.getData(path: BackendEndpoint.getProductData) as List <Map<String,dynamic>>;
List<AddProductInputEntity> products= data.map((e) => AddProductsInputModels.fromJson(e).toEntity()).toList();
  return Right(products);
  }catch(e){
    return Left(ServerFailure(message: e.toString()));
  }
  }
  @override
  Future<Either<Failure, List<AddProductInputEntity>>> getBestSellingProducts()async {
     try{
var data= databaseService.getData(path: BackendEndpoint.getProductData,
query: {

  'limit': 10,
  'orderBy': 'sellingCount',
  'descending': true
}) as List <Map<String,dynamic>>;
List<AddProductInputEntity> products= data.map((e) => AddProductsInputModels.fromJson(e).toEntity()).toList();
  return Right(products);
  }catch(e){
    return Left(ServerFailure(message: e.toString()));
  }
  }
  
}