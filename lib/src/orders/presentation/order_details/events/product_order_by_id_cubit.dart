
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';
import 'package:injectable/injectable.dart';
import '../../../domain/entities/order_details_entity.dart';
import '../../../domain/use_cases/get_order_by_id.dart';

@Injectable()
class OrderByIdCubit extends Cubit<Async<ProductOrderDetailsModel>> {
  final GetProductOrderByIdUseCase getOrderDetailsById;

  OrderByIdCubit(this.getOrderDetailsById)
      : super(const Async.initial());

  Future<void> fetchOrderById(int orderId) async {
    emit( const Async.loading());
    final result = await getOrderDetailsById(orderId);

    result.fold(
      (failure) => emit( Async.failure(failure)),
      (orderDetails) => emit( Async.success(orderDetails)),
    );
  }
}
