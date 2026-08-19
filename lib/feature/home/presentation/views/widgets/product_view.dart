import 'package:e_commerce/core/cubit/cubit/product_cubit.dart';
import 'package:e_commerce/core/repo/products_repo/producte_repo.dart';
import 'package:e_commerce/core/services/get_it_service.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/product_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductCubit(getIt.get<ProducteRepo>()),
      child:   ProductViewBody());
  
  }
}