import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_products_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/domain/repo/order_repo.dart';
import 'package:dartz/dartz.dart';

class GetProductOrdersUseCase
    extends IUseCase<List<ProductOrderDetailsModel>, GetAllOrdersProductsParams> {
  final OrderRepo _repo;
  GetProductOrdersUseCase(this._repo);
  @override
  Future<Either<Failure, List<ProductOrderDetailsModel>>> call(
      GetAllOrdersProductsParams params) {
    return _repo.getProductOrders(params);}
}
