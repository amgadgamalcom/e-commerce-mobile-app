import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/domain/repo/cart_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateProductCartUseCase
    extends IUseCase<void, UpdateProductCartParams> {
  final CartRepo _repo;
  UpdateProductCartUseCase(this._repo);

  @override
  Future<Either<Failure, void>> call(UpdateProductCartParams params) async {
    return await _repo.updateProductCart(params);
  }
}

class UpdateProductCartParams {
  final int cartItemID, productID, quantity;
  UpdateProductCartParams({
    required this.productID,
    required this.quantity,
    required this.cartItemID,
  });
  // implement to json
  Map<String, dynamic> toJson() => {
        "_method": "PUT",
        "product_id": productID,
        "quantity": quantity,
      };
}
