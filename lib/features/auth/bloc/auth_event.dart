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
  const factory AuthEvent.getLocation({
    required double longitude,
    required double latitude,
    required String cityName,
  }) = GetLocation;
  const factory AuthEvent.updateProfilePic({
    required String imageUrl,
    required String publicId,
  }) = UpdateProfilePic;
  const factory AuthEvent.addProduct({
    required List<XFile> images,
    required String name,
    required String category,
    required String description,
    required double price,
  }) = AddProduct;
}
