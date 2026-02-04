import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:nearbuy/core/constants/keys.dart';
import 'package:nearbuy/core/error/failures.dart';
import 'package:nearbuy/core/models/user_model.dart';
import 'package:nearbuy/core/network/api_error_handler.dart';
import 'package:nearbuy/core/network/dio_client.dart';
import 'package:nearbuy/features/auth/service/auth_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

@LazySingleton(as: AuthService)
class AuthServiceImplementation implements AuthService {
  final Dio _dio;

  AuthServiceImplementation(DioClient dioClient) : _dio = dioClient.dio;
  @override
  Future<Either<Failure, UserModel>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      log('called log in');
      final response = await _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      final UserModel user = UserModel.fromMap(response.data['user']);
      final String token = response.data['token'];
      log(token);
      final securedStorage = FlutterSecureStorage();
      await securedStorage.write(key: tokenKey, value: token);

      return Right(user);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, UserModel>> signupUser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/signup',
        data: {'email': email, 'password': password, 'name': name},
      );
      final UserModel user = UserModel.fromMap(response.data['user']);
      final String token = response.data['token'];
      final securedStorage = FlutterSecureStorage();
      await securedStorage.write(key: tokenKey, value: token);

      return Right(user);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  @override
  Future<UserModel?> validateToken() async {
    try {
      final securedStorage = FlutterSecureStorage();
      final token = await securedStorage.read(key: tokenKey);

      if (token == null) {
        log('token null');
        return null;
      }
      log(token);
      final response = await _dio.post(
        '/auth/isTokenValid',
        options: Options(headers: {'auth-token': token}),
      );
      final UserModel user = UserModel.fromMap(response.data['user']);
      final bool status = response.data['status'];
      if (!status) {
        log('status false');
        return null;
      }
      log(user.toString());
      return user;
    } catch (e) {
      log('${e}logvaldidajdn');
      return null;
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateUserLocation({
    required double latitude,
    required double longitude,
    required String locationName,
    required String userId,
  }) async {
    try {
      final response = await _dio.put(
        '/user/location',
        data: {
          'latitude': latitude,
          'longitude': longitude,
          'locationName': locationName,
          'userId': userId,
        },
      );
      final UserModel user = UserModel.fromMap(response.data['user']);

      return Right(user);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateUserProfilePic({
    required String url,
    required String publicId,
    required String userId,
  }) async {
    try {
      final response = await _dio.put(
        '/user/profilePic',
        data: {'imageUrl': url, 'publicId': publicId, 'userId': userId},
      );
      final UserModel user = UserModel.fromMap(response.data['user']);

      return Right(user);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }

  @override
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
  }) async {
    try {
      // ideally injected

      final images = List.generate(imageUrls.length, (index) {
        return {"url": imageUrls[index], "publicId": imagePublicIds[index]};
      });

      await _dio.post(
        "/product/add",
        data: {
          "title": name,
          "description": description,
          "category": category,
          "price": price,
          "images": images,
          "location": {
            "type": "Point",
            "coordinates": [longitude, latitude],
          },
          "locationName": locationName,
          "userId": userId,
        },
      );

      return const Right(unit);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
