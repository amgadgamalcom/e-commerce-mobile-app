import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/domain/entity/cart_entity.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/cart/domain/entity/selected_location_entity.dart';
import 'package:equatable/equatable.dart';

class CartCubitState extends Equatable {
  final Async<CartEntity> getCartData;
  final Async<String> deleteProduct;
  final Async<String> updateProduct;
  final SelectedLocationEntity selectedLocation;
  final Async<PaymentEntity> completeOrder;
  const CartCubitState({
    this.selectedLocation = const SelectedLocationEntity(),
    this.getCartData = const Async.initial(),
    this.deleteProduct = const Async.initial(),
    this.updateProduct = const Async.initial(),
    this.completeOrder = const Async.initial(),
  });
  @override
  List<Object?> get props => [
        selectedLocation,
        getCartData,
        deleteProduct,
        completeOrder,
        updateProduct,
      ];

  // copy with
  CartCubitState copyWith({
    SelectedLocationEntity? selectedLocation,
    Async<CartEntity>? getCartData,
    Async<String>? deleteProduct,
    Async<PaymentEntity>? completeOrder,
    Async<String>? updateProduct,
  }) {
    return CartCubitState(
      selectedLocation: selectedLocation ?? this.selectedLocation,
      getCartData: getCartData ?? this.getCartData,
      deleteProduct: deleteProduct ?? this.deleteProduct,
      completeOrder: completeOrder ?? this.completeOrder,
      updateProduct: updateProduct ?? this.updateProduct,
    );
  }
}
