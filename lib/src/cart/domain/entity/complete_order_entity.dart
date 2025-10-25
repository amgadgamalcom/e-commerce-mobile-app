class CompleteOrderEntity {
  final int orderID;
  final String serialNumber;
  CompleteOrderEntity({
    required this.orderID,
    required this.serialNumber,
  });
  factory CompleteOrderEntity.fromJson(Map<String, dynamic> json) {
    return CompleteOrderEntity(
      orderID: json['id'],
      serialNumber: json['serial_number'],
    );
  }
}
