part of 'auth_bloc.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    required bool isLoading,
    required bool isError,
    UserModel? user,
    Failure? failure,
    required bool isTokenValid,
  }) = _AuthState;
  factory AuthState.initial() => AuthState(
    isLoading: false,
    isError: false,
    user: null,
    failure: null,
    isTokenValid: false,
  );
}
