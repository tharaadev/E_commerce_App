import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:e_commerce/core/errors/failures.dart';

abstract class ProducteRepo {
  Future<Either<Failure,List<AddProductInputEntity>>> getAllProducts() ;
    Future<Either<Failure,List<AddProductInputEntity>>> getBestSellingProducts() ;
  }