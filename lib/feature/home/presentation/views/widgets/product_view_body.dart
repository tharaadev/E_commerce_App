import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/cubit/cubit/product_cubit.dart';
import 'package:e_commerce/core/widgets/build_app_bar.dart';
import 'package:e_commerce/core/widgets/search_text_field.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/best_selling_bloc_builder.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/best_selling_header.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/custom_home_app_bar.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/product_view_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductViewBody extends StatefulWidget {
  const ProductViewBody({super.key});

  @override
  State<ProductViewBody> createState() => _ProductViewBodyState();
}

class _ProductViewBodyState extends State<ProductViewBody> {

 @override
  void initState() {
    context.read<ProductCubit>().getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: Column(
            children: [
                  SizedBox(height: kTopPadding,),
           buildAppBar(context, title: 'المنتجات',showbackbutton: false),
              SizedBox(height: kTopPadding,),
              SearchTextField(),
                SizedBox(height: 12,),
              
                   ProductViewHeader(productLenght:    context.read<ProductCubit>().productsLenght,),
               SizedBox(height: 8,)
                 
            ],
          ),
          ),
          
          BeatSellingBlocBuilder()],
      ),
    );
  }
}