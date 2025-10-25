import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/domain/repo/order_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';



@LazySingleton()
class GetProductOrderByIdUseCase extends IUseCase<ProductOrderDetailsModel, int> {
  final OrderRepo _repo;

  GetProductOrderByIdUseCase(this._repo);

  @override
  Future<Either<Failure, ProductOrderDetailsModel>> call(int id) {
    return _repo.getOrderByIdUseCase(id);
  }
}
   