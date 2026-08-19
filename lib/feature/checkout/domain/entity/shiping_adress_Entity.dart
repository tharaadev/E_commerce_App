class ShippingAddressEntity {
  String? name;
  String? phone;
  String? city;
  String? adress;
  String? email;
  String? addressDetails;

  ShippingAddressEntity({
    this.name,
    this.phone,
    this.city,
    this.adress,
    this.email,
    this.addressDetails,
  });

  @override
  String toString() {
    return '$adress $city ';
  }
}
