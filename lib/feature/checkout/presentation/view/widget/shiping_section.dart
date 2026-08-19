import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:e_commerce/feature/checkout/presentation/view/widget/Shiping_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShipingSection extends StatefulWidget {
  const ShipingSection({super.key});

  @override
  State<ShipingSection> createState() => _ShipingSectionState();
}

class _ShipingSectionState extends State<ShipingSection>
    with AutomaticKeepAliveClientMixin {
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    super.build(context);

    var orderEntity = context.read<OrderEntity>();
    return Column(
      children: [
        SizedBox(height: 33),
        ShipingItem(
          ontap: () {
            selectedIndex = 0;
            setState(() {
              orderEntity.payWithCash = true;
            });
          },
          isSelected: selectedIndex == 0,
          title: "الغع عند الاستلام",
          subtitle: "التسليم من المكان",
          price: "30",
        ),
        SizedBox(height: 16),
        ShipingItem(
          ontap: () {
            selectedIndex = 1;
            setState(() {
              orderEntity.payWithCash = false;
            });
          },
          isSelected: selectedIndex == 1,
          title: "الغع عند الاستلام",
          subtitle: "التسليم من المكان",
          price: context
              .read<OrderEntity>()
              .cardEntity
              .calculateTotalPrice()
              .toString(),
        ),
      ],
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;
}
