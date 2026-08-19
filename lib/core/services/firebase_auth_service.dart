import 'dart:developer';

import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  
 Future deleteUser()async{
await FirebaseAuth.instance.currentUser!.delete();
 }
  Future<User>createUserWithEmailAndPassword({
    required String email,required String password
  })async{
    try {
 final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword( 
 
   
    email: email,

    password: password,
  );
  return credential.user!;
} on FirebaseAuthException catch (e) {
  log("Exception in FirebaseAuthService.createUserWithEmailAndPassword: ${e.toString()}and code is ${e.code}");
  if (e.code == 'weak-password') {
   throw CustomException(message: "the password provided is too weak .");
  } else if (e.code == 'email-already-in-use') {
  throw CustomException(message:'The account already exists for that email.');
  } else if (e.code == 'network- request-failed') {
  throw CustomException(message:'check the einternet connection.');
  }
  
  else{
     throw CustomException(message:"An error occurred.please try again later");
  }
} catch (e) {
    log("Exception in FirebaseAuthService.createUserWithEmailAndPassword: ${e.toString()}");
 throw CustomException(message:"An error occurred.please try again later");
}
  }

  /////////////
  



  Future<User>signInWithEmailAndPassword({
    required String email,required String password
  })async{
    try {
  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: email,
    password: password,
  );
  return credential.user!;
} on FirebaseAuthException catch (e) {
  log("Exception in FirebaseAuthService.signinWithEmailAndPassword: ${e.toString()}and code is ${e.code}");
  if (e.code == 'user-not-found') {
   throw CustomException(message: "الرقم السري او البريد الالكتروني  غير صحيح .");
  } else if (e.code == 'wrong-password') {
  throw CustomException(message:'الرقم السري او البريد الالكتروني  غير صحيح.');
  }
   else if (e.code == 'invalid-credential') {
  throw CustomException(message:'الرقم السري او البريد الالكتروني  غير صحيح.');
  } 
  
   else if (e.code == 'network-request-failed') {
  throw CustomException(message:'تاكد من الاتصال بالانترنيت ');
  }
  
  else{
     throw CustomException(message:"An error occurred.please try again later");
  }
} catch (e) {
    log("Exception in FirebaseAuthService.createUserWithEmailAndPassword: ${e.toString()}");
 throw CustomException(message:"An error occurred.please try again later");
}
  }



  ///////
  

Future<User> signInWithGoogle() async {


  // final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

  // final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication;

  final credential = GoogleAuthProvider.credential(
    // accessToken: googleAuth?.accessToken,
    // idToken: googleAuth?.idToken,
  );

  return (await FirebaseAuth.instance.signInWithCredential(credential)).user!;


}
//////////////////////////




Future<User> signInWithFacebook() async {

  final LoginResult loginResult = await FacebookAuth.instance.login();

  final OAuthCredential facebookAuthCredential = FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);

  return  (await FirebaseAuth.instance.signInWithCredential(facebookAuthCredential)).user!;
}

bool isLoggedIn(){
  return FirebaseAuth.instance.currentUser!=null;
}
}


