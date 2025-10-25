import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/cart/domain/entity/selected_location_entity.dart';
import 'package:balacona/src/cart/domain/use_cases/complete_order_use_case.dart';
import 'package:balacona/src/cart/domain/use_cases/delete_product_cart_use_case.dart';
import 'package:balacona/src/cart/domain/use_cases/get_cart_data_use_case.dart';
import 'package:balacona/src/cart/domain/use_cases/update_product_cart_use_case.dart';
import 'package:balacona/src/cart/presentation/cart_cubit_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartCubitState> {
  final GetCartDataUseCase _getCartDataUseCase = injector();
  final DeleteProductCartUseCase _deleteProductCartUseCase = injector();
  final CompleteOrderUseCase _completeOrderUseCase = injector();
  final UpdateProductCartUseCase _updateProductCartUseCase = injector();
  CartCubit()
      : super(
          const CartCubitState(),
        );
  Future<void> loadCartData() async {
    emit(state.copyWith(
      getCartData: const Async.loading(),
    ));
    final results = await _getCartDataUseCase(NoParams());
    results.fold((failure) {
      emit(state.copyWith(
        getCartData: Async.failure(failure),
      ));
    }, (data) {
      emit(state.copyWith(
        getCartData: Async.success(data),
      ));
    });
  }

  Future<void> loadCartDataWithoutLoading() async {
    final results = await _getCartDataUseCase(NoParams());
    results.fold((failure) {
      emit(state.copyWith(
        getCartData: Async.failure(failure),
      ));
    }, (data) {
      emit(state.copyWith(
        getCartData: Async.success(data),
      ));
    });
  }

  void deleteProduct(int productID) async {
    emit(state.copyWith(
      deleteProduct: const Async.loading(),
    ));
    final results = await _deleteProductCartUseCase(productID);
    results.fold((failure) {
      emit(state.copyWith(
        deleteProduct: Async.failure(failure),
      ));
    }, (data) async {
      await loadCartDataWithoutLoading();
      emit(state.copyWith(
        deleteProduct: Async.success(data),
      ));
    });
  }

  void updateProduct(UpdateProductCartParams params) async {
    emit(state.copyWith(
      updateProduct: const Async.loading(),
    ));
    final results = await _updateProductCartUseCase(params);
    results.fold((failure) {
      emit(state.copyWith(
        updateProduct: Async.failure(failure),
      ));
    }, (_) async {
      await loadCartDataWithoutLoading();
      emit(state.copyWith(
        updateProduct: const Async.successWithoutData(),
      ));
    });
  }

  void completeOrder() async {
    emit(state.copyWith(
      completeOrder: const Async.loading(),
    ));
    final results = await _completeOrderUseCase(
      CompleteOrderParams(
        deliveryType: state.selectedLocation.outsideOfAbhaCity
            ? "outside_city"
            : "inside_city",
        address: state.selectedLocation.address!,
        latlng: state.selectedLocation.latlng!,
      ),
    );
    results.fold((failure) {
      emit(state.copyWith(
        completeOrder: Async.failure(failure),
      ));
    }, (data) async {
      await loadCartDataWithoutLoading();
      emit(state.copyWith(
        completeOrder: Async.success(data),
      ));
    });
  }

  void switchAbhaCity(bool newval) {
    emit(state.copyWith(
      selectedLocation: state.selectedLocation.copyWith(
        outsideOfAbhaCity: newval,
      ),
    ));
  }

  void setSelectedLocation(SelectedLocationEntity entity) {
    emit(state.copyWith(
      selectedLocation: entity,
    ));
  }

  @override
  void emit(CartCubitState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
