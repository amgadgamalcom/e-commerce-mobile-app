import 'package:balacona/core/core.dart';
import 'package:equatable/equatable.dart';

class ProductCardState extends Equatable {
  final Async<String> toggleFavorite;
  final Async<String> addToCart;
  const ProductCardState({
    this.toggleFavorite = const Async.initial(),
    this.addToCart = const Async.initial(),
  });
  ProductCardState copyWith({
    Async<String>? toggleFavorite,
    Async<String>? addToCart,
  }) =>
      ProductCardState(
        toggleFavorite: toggleFavorite ?? this.toggleFavorite,
        addToCart: addToCart ?? this.addToCart,
      );
  @override
  List<Object?> get props => [toggleFavorite, addToCart];
}
