import 'package:dartz/dartz.dart';
import 'package:nearbuy/core/error/failures.dart';
import 'package:nearbuy/core/models/product_model.dart';

abstract class ProductService {
  Future<Either<Failure, List<ProductModel>>> getAllProducts({
    required String userId,
  });
}
