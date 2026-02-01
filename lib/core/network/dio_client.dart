import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:nearbuy/core/constants/keys.dart';

@injectable
class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      ),
    );
  }
}
