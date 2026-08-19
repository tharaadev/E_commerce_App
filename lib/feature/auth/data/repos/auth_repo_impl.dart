import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/core/services/data_service.dart';
import 'package:e_commerce/core/services/firebase_auth_service.dart';
import 'package:e_commerce/core/services/shared_prefrences_singlton.dart';
import 'package:e_commerce/core/utlis/backend_endpoint.dart';
import 'package:e_commerce/feature/auth/data/models/user_modle.dart';
import 'package:e_commerce/feature/auth/domain/entites/user_entity.dart';
import 'package:e_commerce/feature/auth/domain/repos/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthService firebaseAuthService;
  final DatabaseService databaseService ;

  AuthRepoImpl({ required this.databaseService,  required this.firebaseAuthService});
  @override
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword
  (String email, String password,String name)async {
    User? user;
    try{
 user=await firebaseAuthService.createUserWithEmailAndPassword(email: email, password: password);
var userEntity=UserEntity(name: name, email: email, uId: user.uid);
await addUserData(user: userEntity);
return Right(userEntity);
  
  } on CustomException catch(e){
    if(user!= null){
      await firebaseAuthService.deleteUser();
    }
 return left(ServerFailure( message: e.message));
  }catch(e){
       if(user!= null){
      await firebaseAuthService.deleteUser();
    }
    log("Exception in createUserWithEmailAndPassword: ${e.toString()}");
    return left(ServerFailure( message: "حدث خطا ما يرجى المحاولة مرة اخرى"));
  }}
  
  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword(String email, String password)async {
      try{
var user=await firebaseAuthService.signInWithEmailAndPassword(email: email, password: password);
var userEntity= await getUserData(uid: user.uid);
await saveUserData(user: userEntity);
return Right(userEntity);
// return Right(UserModle.fromFirebaseUser(user));
  
  } on CustomException catch(e){
 return left(ServerFailure( message: e.message));
  }catch(e){
    log("Exception in createUserWithEmailAndPassword: ${e.toString()}");
    return left(ServerFailure( message: "حدث خطا ما يرجى المحاولة مرة اخرى"));
  }


  }
  
  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle()async {
User? user;
        try{
 user=await firebaseAuthService.signInWithGoogle();
var userEntity=UserModle.fromFirebaseUser(user);
var isUserExists=await databaseService.checkIfDataExists(path: BackendEndpoint.isUserExists,
documentId: user.uid);
if(isUserExists){
  await getUserData(uid: user.uid);
}else{
await addUserData(user: userEntity);
}

return Right(userEntity);
  
  } catch(e){
     if(user!= null){
      await firebaseAuthService.deleteUser();
    }
    log("Exception in createUserWithgoogle ${e.toString()}");
    return left(ServerFailure( message: "حدث خطا ما يرجى المحاولة مرة اخرى"));
  }



  }
  
  @override
  Future<Either<Failure, UserEntity>> signInWithFacebook()async {
    User? user;
         try{
 user=await firebaseAuthService.signInWithFacebook();
var userEntity=UserModle.fromFirebaseUser(user);
await addUserData(user: userEntity);
return Right(userEntity);
  
  } catch(e){
      if(user!= null){
      await firebaseAuthService.deleteUser();
    }
    log("Exception in AuthRepoImpl.createUserWithfacebook ${e.toString()}");
    return left(ServerFailure( message: "حدث خطا ما يرجى المحاولة مرة اخرى"));
  }
  }
  
  @override
  Future addUserData({required UserEntity user})async {
  await databaseService.addData(path: BackendEndpoint.addUserData, 
  data: UserModle.fromEntity(user).toMap()
  , documentId: user.uId);
  }
  
  @override
  Future<UserEntity> getUserData({required String uid})async {
var userData=await databaseService.getData(path: BackendEndpoint.getUserData,
 documentId: uid);
 return UserModle.fromJson(userData);
  }
  
  @override
  Future saveUserData({required UserEntity user}) async{
   var jsonData= jsonEncode(UserModle.fromEntity(user).toMap());

   await SharedPrefrencesSinglton.setString(kuser, jsonData);
  }
}