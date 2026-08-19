part of 'singup_cubit.dart';

@immutable
sealed class SingupState {}

final class SingupInitial extends SingupState {}
final class SingupLoading extends SingupState {}
final class SingupSuccess extends SingupState {
  final UserEntity userEntity;


  SingupSuccess({required this.userEntity});}
final class SingupFailure extends SingupState {
  final String message;

  SingupFailure({required this.message});
}
