  import 'dart:io';

import 'package:e_commerce/core/entity/add_product_input_entity.dart';

AddProductInputEntity getDummyProduct(){
  return AddProductInputEntity(expirationMonths: 8, numberofCalories: 0, unitAmount:
   0, name: 'jj', code: 'nn', description: '',
    price: 00, image: File(''), isFeatured: true, reviews: []       );

}
List<AddProductInputEntity> getDummyProducts(){
  return [
getDummyProduct(),
getDummyProduct(),
getDummyProduct(),
getDummyProduct(),
getDummyProduct(),
getDummyProduct(),
  ];
}
