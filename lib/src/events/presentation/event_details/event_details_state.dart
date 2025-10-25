import 'package:balacona/core/core.dart';
import 'package:balacona/src/events/domain/entities/event_details_entity.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:equatable/equatable.dart';

import '../../../cart/domain/entity/payment_entity.dart';

class EventDetailsState extends Equatable {
  final Async<EventDetailsEntity> getData;
  final Async<String> toggleFavorite;
  final Async<PaymentEntity> bookEvent;
  const EventDetailsState({
    this.getData = const Async.initial(),
    this.toggleFavorite = const Async.initial(),
    this.bookEvent = const Async.initial(),
  }) : super();

  @override
  List<Object?> get props => [
        getData,
        toggleFavorite,
        bookEvent,
      ];
  EventDetailsState copyWith(
      {Async<EventDetailsEntity>? getData,
      Async<String>? toggleFavorite,
      Async<PaymentEntity>? bookEvent}) {
    return EventDetailsState(
      getData: getData ?? this.getData,
      toggleFavorite: toggleFavorite ?? this.toggleFavorite,
      bookEvent: bookEvent ?? this.bookEvent,
    );
  }
}
