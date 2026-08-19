import 'package:e_commerce/constanr.dart';
import 'package:e_commerce/core/helper_function/build_error_bar.dart';
import 'package:e_commerce/core/widgets/custom_buttom.dart';
import 'package:e_commerce/core/widgets/custom_textField.dart';
import 'package:e_commerce/core/widgets/password_field.dart';
import 'package:e_commerce/feature/auth/presentation/cubits/signup_cubit/singup_cubit.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/have_an_account_widget.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/terms_and_condition.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupViewBody extends StatefulWidget {
  const SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  final GlobalKey<FormState>formKey=GlobalKey();
  AutovalidateMode autovalidateMode =AutovalidateMode.disabled;
   late  String email,userName,password;
     late  bool isTermsAccepted =false;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child:Padding(
        padding: const EdgeInsets.symmetric(horizontal: kHorizentelPadding),
        child: Form(
          key:formKey,
          autovalidateMode: autovalidateMode,
                    child: Column(children: [
            SizedBox(height: 24,),
            CustomTextFormfield(hintText: 'الاسم الكامل', textInputType: TextInputType.name, onSaved: (String?value) { 
              userName=value!;
             },),
             SizedBox(height: 16,),
              CustomTextFormfield(hintText: 'البريد الالكتروني', textInputType: TextInputType.emailAddress, onSaved: (String? value) { 
                email=value!;
               },),
               SizedBox(height: 16,),
             PasswordField(onSaved: (value) {
                password=value!;
             },),
                  SizedBox(height: 16,),
               TermsAndCondition(onChanged: ( value) { 
                isTermsAccepted=value;
                },) ,
               SizedBox(height: 30,),
               CustomButtom(onPressed: (){
                if(formKey.currentState!.validate()){
                  formKey.currentState!.save();
                if(  isTermsAccepted){
       context.read<SingupCubit>().createUserWithEmailAndPassword(email, password, userName);
                }else{
                  buildErrorBar(context, "يجب عليك الموافقة على الشروط والاحكام");
                } 
                 
                }
                else{
                  setState(() {
                    autovalidateMode=AutovalidateMode.always;
                  });
                }
               }, text: 'انشاء حساب جديد'),
               SizedBox(height: 26,),
               HaveAnAccountWidget(),
          ],),
        ),
      )
    );
  }
}