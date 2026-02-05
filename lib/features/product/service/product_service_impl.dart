import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:nearbuy/core/error/failures.dart';
import 'package:nearbuy/core/models/product_model.dart';
import 'package:nearbuy/core/network/api_error_handler.dart';
import 'package:nearbuy/core/network/dio_client.dart';
import 'package:nearbuy/features/product/service/product_service.dart';

@LazySingleton(as: ProductService)
class ProductServiceImplementation implements ProductService {
  final Dio _dio;

  ProductServiceImplementation(DioClient dioClient) : _dio = dioClient.dio;

  @override
  Future<Either<Failure, List<ProductModel>>> getAllProducts({
    required String userId,
  }) async {
    try {
      // ideally injected via DI

      final response = await _dio.get("/product/$userId");

      final List productsJson = response.data["products"];

      final products = productsJson
          .map((json) => ProductModel.fromMap(json))
          .toList();
      log(products.toString());
      return Right(products);
    } catch (e) {
      log(e.toString());
      return Left(ApiErrorHandler.handle(e));
    }
  }
}
