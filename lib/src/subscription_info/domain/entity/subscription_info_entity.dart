import 'package:equatable/equatable.dart';

class SubscriptionInfoEntity {
  final SubscriptionEntity subscription;
  final bool isActive;
  final int remainingDays;
  const SubscriptionInfoEntity({
    required this.subscription,
    required this.isActive,
    required this.remainingDays,
  });
  factory SubscriptionInfoEntity.fromJson(Map<String, dynamic> json) {
    return SubscriptionInfoEntity(
      subscription: SubscriptionEntity.fromJson(json),
      isActive: json["is_active"],
      remainingDays: json["remaining_days"],
    );
  }
}

class SubscriptionEntity extends Equatable {
  final int id;
  final String userName;
  final String serialId;
  final DateTime startDate;
  final DateTime endDate;
  final String price;
  final String taxValue;
  final String total;
  final String createdAt;

  const SubscriptionEntity({
    required this.id,
    required this.userName,
    required this.serialId,
    required this.startDate,
    required this.endDate,
    required this.price,
    required this.taxValue,
    required this.total,
    required this.createdAt,
  });
  factory SubscriptionEntity.fromJson(Map<String, dynamic> json) {
    return SubscriptionEntity(
      id: json["subscription"]["id"],
      userName: json["subscription"]["user_name"],
      serialId: json["subscription"]["serial_id"],
      startDate: DateTime.parse(json["subscription"]["start_date"]),
      endDate: DateTime.parse(json["subscription"]["end_date"]),
      price: json["subscription"]["price"],
      taxValue: json["subscription"]["tax_value"],
      total: json["subscription"]["total"],
      createdAt: json["subscription"]["created_at"],
    );
  }
  @override
  List<Object?> get props => [
        id,
        userName,
        serialId,
        startDate,
        endDate,
        price,
        taxValue,
        total,
        createdAt,
      ];
}
