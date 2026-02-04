import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:nearbuy/core/error/failures.dart';
import 'package:nearbuy/core/models/product_model.dart';
import 'package:nearbuy/features/product/service/product_service.dart';

part 'product_event.dart';
part 'product_state.dart';
part 'product_bloc.freezed.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductService productService;
  ProductBloc(this.productService) : super(ProductState.initial()) {
    on<GetProducts>((event, emit) async {
      emit(state.copyWith(isError: false, isLoading: true, failure: null));
      final result = await productService.getAllProducts(userId: event.userId);
      result.fold(
        (failure) => emit(
          state.copyWith(failure: failure, isError: true, isLoading: false),
        ),
        (products) => emit(
          state.copyWith(
            failure: null,
            isError: false,
            isLoading: false,
            products: products,
          ),
        ),
      );
    });
  }
}
