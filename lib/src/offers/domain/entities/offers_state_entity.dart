class OffersStateEntity {
  final bool isSubscribed;
  final bool isExpired;

  OffersStateEntity({required this.isSubscribed, required this.isExpired});
  // implement from json
  factory OffersStateEntity.fromJson(Map<String, dynamic> json) {
    return OffersStateEntity(
      isSubscribed: json['is_subscribed'],
      isExpired: json['has_expired_subscription'],
    );
  }
}
