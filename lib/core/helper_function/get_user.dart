import 'dart:convert';

import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/services/shared_prefrences_singlton.dart';
import 'package:e_commerce/feature/auth/data/models/user_modle.dart';
import 'package:e_commerce/feature/auth/domain/entites/user_entity.dart';

UserEntity  getUser(){
  var jsonString =SharedPrefrencesSinglton.getString(kuser);
  var userEntity= UserModle.fromJson(jsonDecode(jsonString));
  return userEntity;
}