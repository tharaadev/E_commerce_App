
import 'package:e_commerce/core/helper_function/build_error_bar.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/stepItem.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckoutStep extends StatelessWidget {
  const CheckoutStep({super.key, required this.currentpage, required this.pageController});
final int currentpage; final 
PageController pageController;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: 
        List.generate(4, (index){
          return Expanded(child: GestureDetector(onTap: (){
            if(context.read<OrderEntity>().payWithCash != null){
pageController.animateToPage(index, duration: Duration(milliseconds: 300), curve: Curves.bounceOut);
          }else{
            buildErrorBar(context, "يرجى الاختيار اولا ");
          }
          },
            child: Stepitem(index:(index+1).toString() ,
            isActive: index <=currentpage,
            text: getSteps()[index],),
          ));
        })
      
    );
  }

}
  List<String> getSteps(){
    return [
      'الشحن','العنوان' ,'الدفع ',   ];
  }