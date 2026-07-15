import 'package:equatable/equatable.dart';

import '../../data/models/product_model.dart';

enum ProductStatus {
  initial,
  loading,
  success,
  loadingMore,
  failure,
}

class ProductState extends Equatable {
  final ProductStatus status;
  final List<ProductModel> products;
  final bool hasReachedMax;
  final int skip;
  final int total;
  final String? errorMessage;

  const ProductState({
    this.status = ProductStatus.initial,
    this.products = const [],
    this.hasReachedMax = false,
    this.skip = 0,
    this.total = 0,
    this.errorMessage,
  });

  ProductState copyWith({
    ProductStatus? status,
    List<ProductModel>? products,
    bool? hasReachedMax,
    int? skip,
    int? total,
    String? errorMessage,
  }) {
    return ProductState(
      status: status ?? this.status,
      products: products ?? this.products,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      skip: skip ?? this.skip,
      total: total ?? this.total,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        products,
        hasReachedMax,
        skip,
        total,
        errorMessage,
      ];
}