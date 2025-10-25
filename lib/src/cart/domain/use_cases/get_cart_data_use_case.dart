import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/domain/entity/cart_entity.dart';
import 'package:balacona/src/cart/domain/repo/cart_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCartDataUseCase extends IUseCase<CartEntity, NoParams> {
  final CartRepo _cartRepo;
  GetCartDataUseCase(this._cartRepo);
  @override
  Future<Either<Failure, CartEntity>> call(NoParams params) async {
    return await _cartRepo.getCartData();
  }
}
