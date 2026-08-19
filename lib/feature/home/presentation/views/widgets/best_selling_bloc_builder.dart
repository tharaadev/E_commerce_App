import 'package:e_commerce/core/cubit/cubit/product_cubit.dart';
import 'package:e_commerce/core/helper_function/getDummy_product.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/best_selling_grid_view.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/custom_error_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BeatSellingBlocBuilder extends StatelessWidget {
  const BeatSellingBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        
        
        
         if(state is ProductFailure){
          return CustomErrorWidget(text: state.errorMessage);
        }
      if(state is ProductSuccess){
          return BestSellingGridView(products: 
            state.products);
      }
        return Skeletonizer.sliver(
            enabled:true,
            child: BestSellingGridView(products: getDummyProducts(),),
          );
      },
    );
  }
}
