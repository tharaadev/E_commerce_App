import 'dart:io';

import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/utlis/app_color.dart';
import 'package:e_commerce/core/widgets/custom_buttom.dart';
import 'package:e_commerce/core/widgets/custom_textField.dart';
import 'package:e_commerce/core/widgets/password_field.dart';
import 'package:e_commerce/feature/auth/presentation/cubits/signin_cubit/signin_cubit.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/dont_have_widget.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/or_driver.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/social_login_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninViewBody extends StatefulWidget {
  const SigninViewBody({super.key});

  @override
  State<SigninViewBody> createState() => _SigninViewBodyState();
}

class _SigninViewBodyState extends State<SigninViewBody> {
 AutovalidateMode autovalidateMode=AutovalidateMode.disabled;
  late String email,password;
  final GlobalKey<FormState> formkey=GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: kHorizentelPadding),
    child: SingleChildScrollView(
      child: Form(
        key: formkey,
        autovalidateMode: autovalidateMode,
        child: Column(
          children: [
            SizedBox(height: 24,),
            CustomTextFormfield(
              hintText: 'البريد الالكتروني', textInputType: TextInputType.emailAddress, onSaved: (value ) {  
                email=value!;
              },),
              SizedBox(height: 16,),
              PasswordField(onSaved: (value ) {password=value!;  } ,),
                
                  SizedBox(height: 16,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('نسيت كلمة المرور؟',style: TextStyle(
                        color:AppColor.lightPrimaryColor,
                        fontSize: 13,
                        fontFamily: "cairo",
                        fontWeight: FontWeight.w600,
                        height: 0.13
                      ),),
                    ],
                  ),
                      SizedBox(height: 32,),
                      CustomButtom(onPressed: (){
                        if(formkey.currentState!.validate()){
                          formkey.currentState!.save();
                          context.read<SigninCubit>().signIn(email, password);
                        }
                        else{
                          autovalidateMode=AutovalidateMode.always;
                          setState(() {
                            
                          });
                        }
                      }, text: 'تسجيل دخول'),
                           SizedBox(height: 32,),
                      DonntHaveWedjet(),
                         SizedBox(height: 32,),
                         OrDriver(),
                            SizedBox(height: 16,),
                         SocialLoginButton(title: 'تسجيل دخول بواسطة غوغل',
                          image: 'assets/images/Social Icons.svg',
                           onpressed: () { 
                            context.read<SigninCubit>().signInWithGoogle();
                            },),
         SizedBox(height: 16,),
                        Platform.isIOS ?    Column(
                          children: [
                            SocialLoginButton(title: 'تسجيل دخول بواسطة ابل',
                              image: 'assets/images/Social Icons-1.svg', onpressed: () {  },),
                              SizedBox(height: 16,),
                          ],
                        ):SizedBox(),




         
                            SocialLoginButton(title: 'تسجيل دخول بواسطة فيسبوك',
                          image: 'assets/images/Social Icons-2.svg',
                           onpressed: () { 
                               context.read<SigninCubit>().signInWithFacebook();
                            },),
                      
            
          ],
        ),
      ),
    ),);
  }
}
