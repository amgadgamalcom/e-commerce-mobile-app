import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_products_params.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:equatable/equatable.dart';

class AllOrdersState extends Equatable {
  final GetAllOrdersProductsParams productsParams;
  final GetAllOrdersEventsParams eventsParams;
  final Async<List<OrderDetailsEntity>> productOrders;
  final Async<List<OrderDetailsEntity>> eventOrders;
  final OrdersMode mode;
  const AllOrdersState({
    this.productsParams = const GetAllOrdersProductsParams(),
    this.eventsParams = const GetAllOrdersEventsParams(),
    this.eventOrders = const Async.initial(),
    this.productOrders = const Async.initial(),
    this.mode = OrdersMode.products,
  });

  @override
  List<Object?> get props => [
        productsParams,
        eventsParams,
        eventOrders,
        productOrders,
        mode,
      ];
  AllOrdersState copyWith({
    GetAllOrdersProductsParams? productsParams,
    GetAllOrdersEventsParams? eventsParams,
    Async<List<OrderDetailsEntity>>? productOrders,
    Async<List<OrderDetailsEntity>>? eventOrders,
    OrdersMode? mode,
  }) {
    return AllOrdersState(
      productsParams: productsParams ?? this.productsParams,
      eventsParams: eventsParams ?? this.eventsParams,
      eventOrders: eventOrders ?? this.eventOrders,
      productOrders: productOrders ?? this.productOrders,
      mode: mode ?? this.mode,
    );
  }
}

enum OrdersMode {
  products,
  events;

  static OrdersMode fromString(String name) {
    if (name == "product") {
      return products;
    } else {
      return events;
    }
  }
}
