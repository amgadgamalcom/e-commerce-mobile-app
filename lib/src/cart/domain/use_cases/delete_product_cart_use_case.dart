import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/domain/repo/cart_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteProductCartUseCase extends IUseCase<String, int> {
  DeleteProductCartUseCase(this._cartRepository);
  final CartRepo _cartRepository;
  @override
  Future<Either<Failure, String>> call(int productID) async {
    return await _cartRepository.deleteProduct(productID);
  }
}
