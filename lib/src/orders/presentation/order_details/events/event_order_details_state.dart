import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:equatable/equatable.dart';

class EventOrderDetailsState extends Equatable {
  final Async<OrderDetailsEntity> getDeta;

  const EventOrderDetailsState({
    this.getDeta = const Async.initial(),
  });

  @override
  List<Object?> get props => [getDeta];

  // copy with
  EventOrderDetailsState copyWith({
    Async<OrderDetailsEntity>? getDeta,
  }) {
    return EventOrderDetailsState(
      getDeta: getDeta ?? this.getDeta,
    );
  }
}
