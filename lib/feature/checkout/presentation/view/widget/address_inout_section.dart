import 'package:e_commerce/core/widgets/custom_textField.dart';
import 'package:e_commerce/feature/checkout/domain/entity/order_entity.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressInoutSection extends StatelessWidget {
  const AddressInoutSection({
    super.key,
    required this.formState,
    required this.valueListenable,
  });
  final GlobalKey<FormState> formState;
  final ValueListenable<AutovalidateMode> valueListenable;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ValueListenableBuilder<AutovalidateMode>(
        valueListenable: valueListenable,
        builder: (context, value, child) => Form(
          key: formState,
          autovalidateMode: value,
          child: Column(
            children: [
              SizedBox(height: 24),
              CustomTextFormfield(
                hintText: "الاسم الكامل",
                textInputType: TextInputType.text,
                onSaved: (value) {
                  context.read<OrderEntity>().shippingAddressEntity!.name =
                      value;
                },
              ),
              SizedBox(height: 16),
              CustomTextFormfield(
                hintText: " البريد الالكتروني",
                textInputType: TextInputType.text,
                onSaved: (value) {
                  context.read<OrderEntity>().shippingAddressEntity!.email =
                      value;
                },
              ),
              SizedBox(height: 16),
              CustomTextFormfield(
                hintText: " العنوان",
                textInputType: TextInputType.text,
                onSaved: (value) {
                  context.read<OrderEntity>().shippingAddressEntity!.adress =
                      value;
                },
              ),
              SizedBox(height: 16),

              CustomTextFormfield(
                hintText: "المدينة ",
                textInputType: TextInputType.text,
                onSaved: (value) {
                  context.read<OrderEntity>().shippingAddressEntity!.city =
                      value;
                },
              ),
              SizedBox(height: 16),
              CustomTextFormfield(
                hintText: " رقم الشقة",
                textInputType: TextInputType.text,
                onSaved: (value) {
                  context
                          .read<OrderEntity>()
                          .shippingAddressEntity!
                          .addressDetails =
                      value;
                },
              ),
              SizedBox(height: 16),

              CustomTextFormfield(
                hintText: "  الهاتف رقم ",
                textInputType: TextInputType.number,
                onSaved: (value) {
                  context.read<OrderEntity>().shippingAddressEntity!.phone =
                      value;
                },
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
