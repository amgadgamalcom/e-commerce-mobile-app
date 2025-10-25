import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/entities/event_details_entity.dart';

import '../../../cart/domain/entity/payment_entity.dart';

abstract class EventsRepo {
  DomainServiceType<EventDetailsEntity> getData(int eventID);
  DomainServiceType<String> toggleFavorite(int eventID);
  DomainServiceType<PaymentEntity> bookEvent(int eventID);
}
