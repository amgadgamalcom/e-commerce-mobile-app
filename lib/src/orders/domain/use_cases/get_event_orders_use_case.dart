import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/domain/repo/order_repo.dart';
import 'package:dartz/dartz.dart';

class GetEventOrdersUseCase
    extends IUseCase<List<EventOrderDetailsModel>, GetAllOrdersEventsParams> {
  final OrderRepo _repo;
  GetEventOrdersUseCase(this._repo);
  @override
  Future<Either<Failure, List<EventOrderDetailsModel>>> call(
      GetAllOrdersEventsParams params) async {
    return await _repo.getEventOrders(params);
  }
}     
    