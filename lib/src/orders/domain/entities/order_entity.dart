import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_state.dart';

class OrderEntity {
  final int id;
  final OrdersMode type;
  final String storeName;
  final String orderNumber;
  final double totalPrice;
  final DateTime createdAt;
  final AllOrdersStatusTypes status;

  OrderEntity({
    required this.id,
    required this.type,
    required this.storeName,
    required this.orderNumber,
    required this.totalPrice,
    required this.createdAt,
    required this.status,
  });

  // implement example
  static OrderEntity get example {
    return OrderEntity(
      id: 1,
      type: OrdersMode.events,
      storeName: 'متجر الإلكترونيات الحديثة',
      orderNumber: '452933',
      totalPrice: 100,
      createdAt: DateTime.now(),
      status: AllOrdersStatusTypes.newType,
    );
  }

  factory OrderEntity.fromJson(Map<String, dynamic> json) {
    return OrderEntity(
      id: json['id'] ?? 0,
      storeName: json['storeName'] ?? "",
      type: OrdersMode.fromString(json["type"] ?? ""),
      orderNumber: json['orderNumber'] ?? "",
      totalPrice: json['totalPrice'] ?? 0,
      createdAt: DateTime.parse(json['createdAt'] ?? "${DateTime.now()}"),
      status: AllOrdersStatusTypes.fromString(json['type'] ?? ""),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'storeName': storeName,
      'type': type.name,
      'orderNumber': orderNumber,
      'totalPrice': totalPrice,
      'createdAt': createdAt.toIso8601String(),
      'status': status.toString(),
    };
  }
}
