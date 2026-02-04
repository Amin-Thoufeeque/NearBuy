part of 'product_bloc.dart';

@freezed
abstract class ProductState with _$ProductState {
  const factory ProductState({
    required bool isLoading,
    required bool isError,
    required List<ProductModel> products,
    Failure? failure,
  }) = _ProductState;

  factory ProductState.initial() =>
      ProductState(isLoading: false, isError: false, products: []);
}
