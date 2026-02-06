import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:nearbuy/core/constants/keys.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:nearbuy/core/network/api_error_handler.dart';

@injectable
class DioClient {
  late final Dio dio;
  final _storage = const FlutterSecureStorage();

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      ),
    );

    _addInterceptors();
  }

  void _addInterceptors() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _storage.read(key: 'auth_token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (e.response?.statusCode == 401) {
            ApiErrorHandler.handle(e);
          }
          return handler.next(e);
        },
      ),
    );
  }
}
