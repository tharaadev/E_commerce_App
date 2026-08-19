import 'package:e_commerce/feature/home/domain/entities/bottom_navigation_bar_entity.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/active_item.dart';
import 'package:e_commerce/feature/home/presentation/views/widgets/inactive_item.dart';
import 'package:flutter/material.dart';

class NavigationBarItem extends StatelessWidget{
  final BottomNavigationBarEntity bottomNavigationBarEntity;
  final bool isSelected;
  const NavigationBarItem({super.key, required this.isSelected, required this.bottomNavigationBarEntity});

  
  @override
  Widget build(BuildContext context) {
   return isSelected? ActiveItem(image:bottomNavigationBarEntity.activeImage ,
   text: bottomNavigationBarEntity.name,):
   InActiveItem(image:bottomNavigationBarEntity.inActiveImage );
  }

}