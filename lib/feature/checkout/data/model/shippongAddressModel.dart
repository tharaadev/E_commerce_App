import 'package:e_commerce/feature/checkout/domain/entity/shiping_adress_Entity.dart';

class Shippongaddressmodel {
  String? name;
  String? phone;
  String? city;
  String? adress;
  String? email;
  String? addressDetails;

  Shippongaddressmodel({
    this.name,
    this.phone,
    this.city,
    this.adress,
    this.email,
    this.addressDetails,
  });
  factory Shippongaddressmodel.fromEntity(
    ShippingAddressEntity shippingAddressEntity,
  ) {
    return Shippongaddressmodel(
      name: shippingAddressEntity.name,
      phone: shippingAddressEntity.phone,
      city: shippingAddressEntity.city,
      adress: shippingAddressEntity.adress,
      email: shippingAddressEntity.email,
      addressDetails: shippingAddressEntity.addressDetails,
    );
  }
  toJson() => {
    'name': name,
    'phone': phone,
    'city': city,
    'adress': adress,
    'email': email,
    'addressDetails': addressDetails,
  };
}
