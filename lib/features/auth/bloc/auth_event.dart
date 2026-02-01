part of 'auth_bloc.dart';

@freezed
abstract class AuthEvent with _$AuthEvent {
  const factory AuthEvent.logIn({
    required String email,
    required String password,
  }) = LogIn;
  const factory AuthEvent.signUp({
    required String name,
    required String email,
    required String password,
  }) = SignUp;
  const factory AuthEvent.validateToken() = ValidateToken;
}
