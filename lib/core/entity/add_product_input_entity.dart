import 'dart:io';

import 'package:e_commerce/core/entity/review_entity.dart';
import 'package:equatable/equatable.dart';



class AddProductInputEntity  extends Equatable{
  final String name;
  final String code;
  final String description;
  final num price;
  final File image;
  final bool isFeatured;
 String? imageUrl;
 final int expirationMonths;
 final bool isOrganic = false;
 final int numberofCalories;
 final num avgRating =0;
 final  num ratingCount = 0;
 final int unitAmount;
final List<ReviewEntity> reviews ;
  AddProductInputEntity({required this.expirationMonths, required this.numberofCalories, required this.unitAmount, 
  required this.name, required this.code,
   required this.description, required this.price, required this.image,
    required this.isFeatured,  this.imageUrl, required this.reviews});
    
      @override
      List<Object?> get props => [name,code,description,price,image,isFeatured,imageUrl,expirationMonths,isOrganic,numberofCalories,avgRating,ratingCount,unitAmount,reviews];
}
