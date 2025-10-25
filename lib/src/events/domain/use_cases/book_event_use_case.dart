import 'package:balacona/core/core.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/events/domain/repository/events_repo.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';

class BookEventUseCase extends IUseCase<PaymentEntity, int> {
  final EventsRepo _repo;
  BookEventUseCase(this._repo);
  @override
  DomainServiceType<PaymentEntity> call(int eventID) async {
    return await _repo.bookEvent(eventID);
  }
}
