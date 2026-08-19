import 'package:e_commerce/core/helper_function/build_error_bar.dart';
import 'package:e_commerce/feature/auth/presentation/cubits/signup_cubit/singup_cubit.dart';
import 'package:e_commerce/feature/auth/presentation/views/widgets/signup_view-body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignupViewBodyBlocConsumer  extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
return BlocConsumer<SingupCubit, SingupState>(
  listener: (context, state) {
    if(state is SingupSuccess){
      Navigator.pop(context);
    }
    if(state is SingupFailure){
     buildErrorBar(context,state.message);
    }
  },
  builder: (context, state) {
    return  ModalProgressHUD(
     inAsyncCall:state is SingupLoading?true:false, 
      child: SignupViewBody());
  },
);
  }
} 