import 'package:bloc/bloc.dart';
import 'package:e_commerce/feature/auth/domain/entites/user_entity.dart';
import 'package:e_commerce/feature/auth/domain/repos/auth_repo.dart';
import 'package:meta/meta.dart';

part 'singup_state.dart';

class SingupCubit extends Cubit<SingupState> {
    final AuthRepo authRepo;
  SingupCubit(this.authRepo) : super(SingupInitial());


Future<void> createUserWithEmailAndPassword(String email,String password,String name)async{
  emit(SingupLoading());
  final result=await authRepo.createUserWithEmailAndPassword(email, password, name);
  result.fold((failure)=>
  emit(SingupFailure(message: failure.message))
  , (userEntity)=>emit(SingupSuccess(userEntity: userEntity)));
}
}
