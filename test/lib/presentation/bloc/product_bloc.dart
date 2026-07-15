import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repository/product_repository.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  static const int _limit = 20;

  ProductBloc(this.repository) : super(const ProductState()) {
    on<FetchProducts>(_fetchProducts);
  }

  Future<void> _fetchProducts(
    FetchProducts event,
    Emitter<ProductState> emit,
  ) async {

    if (state.status == ProductStatus.loading || state.status == ProductStatus.loadingMore || state.hasReachedMax) return;

    try {

      if (state.products.isEmpty || state.status == ProductStatus.initial) {
        emit(state.copyWith(status: ProductStatus.loading));
      } else {
      emit(state.copyWith(status: ProductStatus.loadingMore));
    }

      final response = await repository.getProducts(
        limit: _limit,
        skip: state.skip,
      );

      final updatedProducts = [
        ...state.products,
        ...response.products,
      ];

      emit(
        state.copyWith(
          status: ProductStatus.success,
          products: updatedProducts,
          skip: state.skip + _limit,
          total: response.total,
          hasReachedMax:
              updatedProducts.length >= response.total,
        ),
      );
    } catch (e) {

      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}