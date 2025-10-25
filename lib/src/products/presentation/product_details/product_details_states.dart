import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:equatable/equatable.dart';

class ProductDetailsState extends Equatable {
  final Async<ProductDetailsEntity?> productDetails;
  final Async<String> productFavorite;
  final Async<String> addToCart;
  const ProductDetailsState({
    this.productDetails = const Async.initial(),
    this.productFavorite = const Async.initial(),
    this.addToCart = const Async.initial(),
  });
  factory ProductDetailsState.initial() => const ProductDetailsState();
  ProductDetailsState copyWith({
    Async<ProductDetailsEntity?>? productDetails,
    Async<String>? productFavorite,
    Async<String>? addToCart,
  }) =>
      ProductDetailsState(
        productDetails: productDetails ?? this.productDetails,
        productFavorite: productFavorite ?? this.productFavorite,
        addToCart: addToCart ?? this.addToCart,
      );
  @override
  List<Object?> get props => [
        productDetails,
        productFavorite,
        addToCart,
      ];
}
