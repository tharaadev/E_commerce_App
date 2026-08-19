import 'package:bloc/bloc.dart';
import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:e_commerce/core/repo/products_repo/producte_repo.dart';
import 'package:meta/meta.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.producteRepo) : super(ProductInitial());
  final ProducteRepo producteRepo;
  int productsLenght=0;
  Future<void> getProducts() async {
    emit(ProductLoading());
    final result = await producteRepo.getAllProducts();
    result.fold((l) => emit(ProductFailure(l.message)), (r) => emit(ProductSuccess(r)));
  }

   Future<void> getBestProducts() async {
    emit(ProductLoading());
    final result = await producteRepo.getBestSellingProducts();
    result.fold((l) => emit(ProductFailure(l.message)), (r) {
      productsLenght=r.length;
      emit(ProductSuccess(r));});
  }
}