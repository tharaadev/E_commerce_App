import 'package:e_commerce/core/entity/add_product_input_entity.dart';
import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable{
  final  AddProductInputEntity addProductInputEntity;
  int count;

  CartItemEntity({required this.addProductInputEntity,this.count=0});
  num  calculateTotalPrice (){return addProductInputEntity.price * count;}
  num calculateTotalOldWight (){return addProductInputEntity.unitAmount * count;}

  increaseCunt(){
    count++;
  }
  decreaseCount(){
    count--;
  }
  
  @override
  List<Object?> get props => [addProductInputEntity,count];
}