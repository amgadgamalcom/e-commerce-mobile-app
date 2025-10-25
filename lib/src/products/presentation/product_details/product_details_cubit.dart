import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/products/domain/use_cases/add_to_card_use_case.dart';
import 'package:balacona/src/products/domain/use_cases/get_product_details_use_case.dart';
import 'package:balacona/src/products/domain/use_cases/toggle_favorite_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'product_details_states.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(const ProductDetailsState());
  final GetProductDetailsUseCase _getProductDetailsUseCase = injector();
  final ToggleFavoriteUseCase _toggleFavoriteUseCase = injector();
  final AddToCardUseCase _addToCardUseCase = injector();
  void getProductDetails(int productID) async {
    emit(state.copyWith(productDetails: const Async.loading()));
    final result = await _getProductDetailsUseCase(productID);
    result.fold(
      (l) => emit(state.copyWith(productDetails: Async.failure(l))),
      (r) => emit(state.copyWith(productDetails: Async.success(r))),
    );
  }

  void toggleFavorite(int productID) async {
    emit(state.copyWith(
      productFavorite: const Async.loading(),
    ));
    final result = await _toggleFavoriteUseCase(productID);
    result.fold(
      (l) {
        emit(state.copyWith(
          productFavorite: Async.failure(l),
        ));
      },
      (r) async {
        emit(state.copyWith(
          productFavorite: Async.success(r),
        ));
      },
    );
  }

  Future<void> addToCart(AddToCartParams params) async {
    emit(state.copyWith(
      addToCart: const Async.loading(),
    ));
    final result = await _addToCardUseCase(params);
    result.fold(
      (l) {
        emit(state.copyWith(
          addToCart: Async.failure(l),
        ));
      },
      (r) async {
        emit(state.copyWith(
          addToCart: Async.success(r),
        ));
      },
    );
  }

  void shareProvider(int providerID) async {
    // final result = await _shareProviderUseCase(providerID);
    // result.fold(
    //   (l) {},
    //   (r) async {
    //     getProviderDetails(providerID);
    //   },
    // );
  }

  @override
  void emit(ProductDetailsState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
