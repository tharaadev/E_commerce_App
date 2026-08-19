import 'package:bloc/bloc.dart';
import 'package:e_commerce/feature/auth/domain/entites/user_entity.dart';
import 'package:e_commerce/feature/auth/domain/repos/auth_repo.dart';
import 'package:meta/meta.dart';

part 'signin_state.dart';

class SigninCubit extends Cubit<SigninState> {
      final AuthRepo authRepo;
  SigninCubit(this.authRepo) : super(SigninInitial());

  
Future<void> signIn(String email,String password)async{
  emit(SigninLoading());
  final result=await authRepo.signInWithEmailAndPassword(email, password, );
  result.fold((failure)=>
  emit(SigninFailure(message: failure.message))
  , (userEntity)=>emit(SigninSuccess(userEntity: userEntity)));
}
////////////////////////////
Future<void> signInWithGoogle()async{
  emit(SigninLoading());
  final result=await authRepo.signInWithGoogle();
  result.fold((failure)=>
  emit(SigninFailure(message: failure.message))
  , (userEntity)=>emit(SigninSuccess(userEntity: userEntity)));
}


///////////////////////
Future<void> signInWithFacebook()async{
  emit(SigninLoading());
  final result=await authRepo.signInWithFacebook();
  result.fold((failure)=>
  emit(SigninFailure(message: failure.message))
  , (userEntity)=>emit(SigninSuccess(userEntity: userEntity)));
}


}
