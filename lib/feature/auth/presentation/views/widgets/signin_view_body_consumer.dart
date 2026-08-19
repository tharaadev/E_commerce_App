import 'package:e_commerce/core/helper_function/build_error_bar.dart';
import 'package:e_commerce/core/widgets/custom_progress_hud.dart';
import 'package:e_commerce/feature/auth/presentation/cubits/signin_cubit/signin_cubit.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/signin_view_body.dart';
import 'package:e_commerce/feature/home/presentation/views/main_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class SigninViewBodyConsumer  extends StatelessWidget{
  const SigninViewBodyConsumer({super.key});

  @override
  Widget build(BuildContext context) {
return BlocConsumer<SigninCubit, SigninState>(
          listener: (context, state) {
         if(state is SigninSuccess){
    Navigator.pushNamed(context, MainView.routeName);
    }
    if(state is SigninFailure){
     buildErrorBar(context,state.message);
    }
          },
          builder: (context, state) {
            return CustomProgressHud(isLoading: state is SigninLoading?true:false,
             child: SigninViewBody(),);
            
          
          },
        );
  }
}
class CustomIndecator extends StatelessWidget{
  const CustomIndecator({super.key});

  @override
  Widget build(BuildContext context) {
   return const   CircularProgressIndicator();
  }
  
}