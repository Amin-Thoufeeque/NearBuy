import "package:dartz/dartz.dart";

import "package:nearbuy/core/error/failures.dart";
import "package:nearbuy/core/models/user_model.dart";

abstract class AuthService {
  Future<Either<Failure, UserModel>> loginUser({
    required String email,
    required String password,
  });
  Future<Either<Failure, UserModel>> signupUser({
    required String name,
    required String email,
    required String password,
  });
  Future<UserModel?> validateToken();

  Future<Either<Failure, UserModel>> updateUserLocation({
    required double latitude,
    required double longitude,
    required String locationName,
    required String userId,
  });
  Future<Either<Failure, UserModel>> updateUserProfilePic({
    required String url,
    required String publicId,
    required String userId,
  });

  Future<Either<Failure, Unit>> addProduct({
    required String userId,
    required String name,
    required List<String> imageUrls,
    required List<String> imagePublicIds,
    required String category,
    required String description,
    required double price,
    required double latitude,
    required double longitude,
    required String locationName,
  });
}
