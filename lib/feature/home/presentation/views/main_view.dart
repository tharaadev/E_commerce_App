import 'package:e_commerce/core/services/get_it_service.dart';
import 'package:e_commerce/feature/home/presentation/cubit/cart_cubit.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/cart_view.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/custom_bottom_navigation_bar.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/home_view.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/product_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainView extends StatefulWidget {
  MainView({super.key});
  static const routeName = 'home_view';
  int currentViewIndex = 0;
  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  int currentViewIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit(),
      child: Scaffold(
        bottomNavigationBar: CustomBottomNavigationBar(
          onItemTapped: (index) {
            currentViewIndex = index;
            setState(() {});
          },
        ),
        body: SafeArea(
          child: IndexedStack(
            index: currentViewIndex,
            children: [const HomeView(), ProductView(), CartView()],
          ),
        ),
      ),
    );
  }
}
