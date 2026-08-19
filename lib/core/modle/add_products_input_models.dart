import 'dart:io';

import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:e_commerce/core/entity/review_entity.dart';
import 'package:e_commerce/core/helper_function/get_avg_rating.dart';
import 'package:e_commerce/core/modle/review_modle.dart';


class AddProductsInputModels {
  final String name;
  final String code;
  final String description;
  final num price;
  final File image;
  final bool isFeatured;
 String? imageUrl;
 final num sellingCount;
  final int expirationMonths;
 final bool isOrganic = false;
 final int numberofCalories;
 final num avgRating ;
 final  num ratingCount = 0;
 final int unitAmount;
final List<ReviewModle> reviews ;
  AddProductsInputModels( {required this.name,
  this.sellingCount=0,
   required this.code,required this.expirationMonths,
  required this.numberofCalories,required this.reviews,
  required this.avgRating,
  // ,required this isOrganic,required this ratingCount,
  required this.unitAmount,
   required this.description, required this.price, required this.image,
    required this.isFeatured,  this.imageUrl});

 factory AddProductsInputModels.fromJson(Map<String,dynamic>json){
      return AddProductsInputModels(
        reviews: (json['reviews'] as List).map((e) => ReviewModle.fromJson(e)).toList(),
        avgRating:getAvarageRating(json['reviews'] ),
        numberofCalories:json['numberofCalories'],
        // isOrganic:json['isOrganic'],
        expirationMonths:json['expirationMonths'],
        name: json['name']
      , code: json['code'], description: json['description'], 
      price: json['price'], 
      image: File(json['image']), isFeatured: json['isFeatured'],
      imageUrl: json['imageUrl'], unitAmount: json['unitAmount'], 
      // ratingCount: json['ratingCount']
      sellingCount: json['sellingCount']
           
      );
    }


    factory AddProductsInputModels.fromEntity(AddProductsInputModels addProductInputEntity){
      return AddProductsInputModels(
        reviews: addProductInputEntity.reviews.map((e) => 
        ReviewModle.fromEntity(e as ReviewEntity)).toList(),
        avgRating:addProductInputEntity.avgRating,
        numberofCalories:addProductInputEntity.numberofCalories,
        // isOrganic:addProductInputEntity.isOrganic,
        expirationMonths:addProductInputEntity.expirationMonths,
        name: addProductInputEntity.name
      , code: addProductInputEntity.code, description: addProductInputEntity.description, 
      price: addProductInputEntity.price, 
      image: addProductInputEntity.image, isFeatured: addProductInputEntity.isFeatured,
      imageUrl: addProductInputEntity.imageUrl, unitAmount: addProductInputEntity.unitAmount, 
      // ratingCount: addProductInputEntity.ratingCount
           
      );
    }


    toJson(){
      return {
        'name':name,
        'code':code,
        'description':description,
        'price':price,
    
        'isFeatured':isFeatured,
        'imageUrl':imageUrl,
        'expirationMonths':expirationMonths,
        'numberofCalories':numberofCalories,
        'unitAmount':unitAmount,
        'isOrganic':isOrganic,
        'reviews': reviews.map((e)=>e.toJson()).toList() 
      };
    }
  AddProductInputEntity   toEntity(){
      return AddProductInputEntity(
        reviews: reviews.map((e) => e.toEntity()).toList(),
        // avgRating:avgRating,
        numberofCalories:numberofCalories,
        // isOrganic:isOrganic,
        expirationMonths:expirationMonths,
        name: name
      , code: code, description: description, 
      price: price, 
      image: image, isFeatured: isFeatured,
      imageUrl: imageUrl, unitAmount: unitAmount, 
      // ratingCount: ratingCount
           
      );
    }
}
         
