import 'package:balacona/core/core.dart';
import 'package:balacona/src/products/domain/repos/product_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddToCardUseCase extends IUseCase<String, AddToCartParams> {
  final ProductRepo _productRepository;
  AddToCardUseCase(this._productRepository);
  @override
  DomainServiceType<String> call(AddToCartParams params) async {
    return await _productRepository.addToCart(params);
  }
}

class AddToCartParams extends Equatable {
  final int productID;
  final int quantity;
  const AddToCartParams({required this.productID, required this.quantity});

  @override
  List<Object?> get props => [
        productID,
        quantity,
      ];
  // implement to json
  Map<String, dynamic> toJson() {
    return {
      "product_id": productID,
      "quantity": quantity,
    };
  }
}
