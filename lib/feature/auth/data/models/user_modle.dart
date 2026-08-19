import 'package:e_commerce/feature/auth/domain/entites/user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserModle extends UserEntity{
  UserModle({required super.name, required super.email, required super.uId});
  factory UserModle.fromFirebaseUser(User user){
    return UserModle(name: user.displayName??"", email: user.email??"", uId: user.uid );
  }
  factory UserModle.fromJson(Map<String,dynamic>json){
    return UserModle(name:json['name'] , email: json['email'], uId: json['uId']);
  }

factory UserModle.fromEntity(UserEntity user){
  return UserModle(name: user.name, email: user.email, uId: user.uId);
}
    toMap() {
   return{ 
    'name':name,
    'email':email,
    'uId':uId
               };
  }
}