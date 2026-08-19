class BottomNavigationBarEntity {
final String activeImage,inActiveImage;
final String name;

  BottomNavigationBarEntity({required this.activeImage,
   required this.inActiveImage, required this.name});

}
List<BottomNavigationBarEntity> get bottomNavigationBarItems=>[
BottomNavigationBarEntity(activeImage: 'assets/images/bar/main.svg',
inActiveImage: 'assets/images/bar/folder/home.svg',
name: 'الرئيسية'),

BottomNavigationBarEntity(activeImage:  'assets/images/bar/markting.svg',
inActiveImage: 'assets/images/bar/folder/shopping.svg',
name: 'المنتجات'),



BottomNavigationBarEntity(activeImage: 'assets/images/bar/products.svg',
inActiveImage:  'assets/images/bar/folder/element-product.svg' ,
name:'سلة التسوق'),



BottomNavigationBarEntity(activeImage: 'assets/images/bar/account.svg',
inActiveImage: 'assets/images/bar/folder/user.svg',
name: "حسابي"),



];