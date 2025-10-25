import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/products/domain/use_cases/add_to_card_use_case.dart';
import 'package:balacona/src/products/domain/use_cases/toggle_favorite_use_case.dart';
import 'package:balacona/src/products/presentation/all_products/widgets/product_card/product_card_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCardCubit extends Cubit<ProductCardState> {
  ProductCardCubit(this.productID) : super(const ProductCardState());
  final ToggleFavoriteUseCase _toggleFavoriteUseCase = injector();
  final AddToCardUseCase _addToCartUseCase = injector();
  final int productID;

  void toggleFavorite() async {
    emit(state.copyWith(
      toggleFavorite: const Async.loading(),
    ));
    final result = await _toggleFavoriteUseCase(productID);
    result.fold(
      (failure) => emit(state.copyWith(
        toggleFavorite: Async.failure(failure),
      )),
      (success) => emit(state.copyWith(
        toggleFavorite: Async.success(success),
      )),
    );
  }

  Future<void> addToCart(int quantity) async {
    emit(state.copyWith(
      addToCart: const Async.loading(),
    ));
    final result = await _addToCartUseCase(
      AddToCartParams(productID: productID, quantity: quantity),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        addToCart: Async.failure(failure),
      )),
      (success) => emit(state.copyWith(
        addToCart: Async.success(success),
      )),
    );
  }

  @override
  void emit(ProductCardState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
