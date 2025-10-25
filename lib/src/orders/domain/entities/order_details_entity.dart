import 'package:balacona/src/events/domain/entities/event_details_entity.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/presentation/all_orders/all_orders_state.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrderDetailsEntity {
  final int id;
  final String serialNumber;
  final DateTime createdAt;
  final OrdersMode type;
  final AllOrdersStatusTypes status;

  OrderDetailsEntity({
    required this.id,
    required this.serialNumber,
    required this.createdAt,
    required this.type,
    required this.status,
  });
}

class ProductOrderDetailsModel extends OrderDetailsEntity {
  final List<CartItemForOrder> products;
  final String qrCode;
  final String invoice;
  final DeliveryDetails deliveryDetails;
  final CustomerModel customer;
  final SystemStore systemStore;
  final String paymentWay;
  final String totalProductsPrice;
  final String deliveryPrice;
  final String taxPrice;
  final String totalIncludesTax;
  ProductOrderDetailsModel({
    required super.id,
    required super.serialNumber,
    required super.createdAt,
    required this.qrCode,
    required this.systemStore,
    required this.invoice,
    super.type = OrdersMode.products,
    required super.status,
    required this.customer,
    required this.products,
    required this.deliveryDetails,
    required this.paymentWay,
    required this.totalProductsPrice,
    required this.deliveryPrice,
    required this.taxPrice,
    required this.totalIncludesTax,
  });
  static ProductOrderDetailsModel get example {
    return ProductOrderDetailsModel(
      id: 0,
      serialNumber: "asdasdasd",
      systemStore: SystemStore.example,
      status: AllOrdersStatusTypes.delivering,
      customer: CustomerModel.example,
      qrCode: "",
      invoice: "",
      createdAt: DateTime.now(),
      products: [],
      deliveryDetails: DeliveryDetails.example,
      paymentWay: "الكتروني",
      totalProductsPrice: "500",
      deliveryPrice: "20",
      taxPrice: "10",
      totalIncludesTax: "530",
    );
  }

  // implement copyWith
  ProductOrderDetailsModel copyWith({
    int? id,
    String? serialNumber,
    DateTime? createdAt,
    OrdersMode? type,
    AllOrdersStatusTypes? status,
    String? qrCode,
    String? invoice,
    CustomerModel? customer,
    SystemStore? systemStore,
    List<CartItemForOrder>? products,
    DeliveryDetails? deliveryDetails,
    String? paymentWay,
    String? totalProductsPrice,
    String? deliveryPrice,
    String? taxPrice,
    String? totalIncludesTax,
  }) {
    return ProductOrderDetailsModel(
      id: id ?? this.id,
      serialNumber: serialNumber ?? this.serialNumber,
      createdAt: createdAt ?? this.createdAt,
      type: type ?? this.type,
      status: status ?? this.status,
      qrCode: qrCode ?? this.qrCode,
      invoice: invoice ?? this.invoice,
      customer: customer ?? this.customer,
      systemStore: systemStore ?? this.systemStore,
      products: products ?? this.products,
      deliveryDetails: deliveryDetails ?? this.deliveryDetails,
      paymentWay: paymentWay ?? this.paymentWay,
      totalProductsPrice: totalProductsPrice ?? this.totalProductsPrice,
      deliveryPrice: deliveryPrice ?? this.deliveryPrice,
      taxPrice: taxPrice ?? this.taxPrice,
      totalIncludesTax: totalIncludesTax ?? this.totalIncludesTax,
    );
  }

  factory ProductOrderDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProductOrderDetailsModel(
      id: json['id'],
      serialNumber: json['serial_number'],
      qrCode: json["qr_code"],
      invoice: json["invoice"] ?? '',
      customer: CustomerModel.fromJson(json["user"]),
      systemStore: SystemStore.fromJson(json["system_store"]),
      status: AllOrdersStatusTypes.fromString(json['status']),
      createdAt: DateTime.parse(json['created_at']),
      products: (json['order_items'] as List)
          .map((product) => CartItemForOrder.fromJson(product))
          .toList(),
      deliveryDetails: DeliveryDetails.fromJson(json['address_details']),
      paymentWay: json['payment_details']["_payment_method"],
      totalProductsPrice: "${json['payment_details']["sub_total"]}",
      deliveryPrice: "${json['payment_details']["delivery_fee"]}",
      taxPrice: "${json['payment_details']["tax"]}",
      totalIncludesTax: "${json['payment_details']["total"]}",
    );
  }
}

class CartItemForOrder {
  final int id;
  final String name;
  final String category;
  final String mainImage;
  final int quantity;
  final String price;
  final String totalPrice;
  final bool isRated;
  CartItemForOrder({
    required this.id,
    required this.name,
    required this.category,
    required this.mainImage,
    required this.quantity,
    required this.price,
    required this.isRated,
    required this.totalPrice,
  });

  // implement copyWith
  CartItemForOrder copyWith({
    int? id,
    String? name,
    String? category,
    String? mainImage,
    int? quantity,
    String? price,
    String? totalPrice,
    bool? isRated,
  }) {
    return CartItemForOrder(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      mainImage: mainImage ?? this.mainImage,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      isRated: isRated ?? this.isRated,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }

  // implement from json
  factory CartItemForOrder.fromJson(Map<String, dynamic> json) {
    return CartItemForOrder(
      id: json["products"]["id"],
      name: json["products"]["name"],
      category: json["products"]["category"],
      mainImage: json["products"]["main_image"],
      isRated: json["is_rated"],
      quantity: json["quantity"],
      price: json["price"],
      totalPrice: json["total_price"],
    );
  }
}

class EventOrderDetailsModel extends OrderDetailsEntity {
  final String qrCodeUrl;
  final String festivalInvoice;
  final String price;
  final EventDetailsEntity event;
  final String taxPrice;
  final String totalIncludesTax;
  final CustomerModel customer;
  final bool isRated;

  EventOrderDetailsModel({
    required super.id,
    required super.serialNumber,
    required this.qrCodeUrl,
    required this.festivalInvoice,
    required super.status,
    required this.price,
    required super.createdAt,
    required this.isRated,
    super.type = OrdersMode.events,
    required this.event,
    required this.customer,
    required this.taxPrice,
    required this.totalIncludesTax,
  });

  factory EventOrderDetailsModel.fromJson(Map<String, dynamic> json) {
    return EventOrderDetailsModel(
      id: json['id'],
      serialNumber: json['serial_number'],
      qrCodeUrl: json['qr_code_url'],
      isRated: json["is_rated"],
      festivalInvoice: json['festival_invoice'],
      customer: CustomerModel.fromJson(json['user']),
      status: AllOrdersStatusTypes.fromString(json['status']),
      price: json["payment_details"]?['sub_total'],
      createdAt: DateTime.parse(json['created_at']),
      event: EventDetailsEntity.fromJson(json['festival']),
      taxPrice: "${json["payment_details"]?['tax']}",
      totalIncludesTax: "${json["payment_details"]?['total']}",
    );
  }
  // implement example
  static EventOrderDetailsModel get example {
    return EventOrderDetailsModel(
      id: 1,
      serialNumber: "EVT123456",
      customer: CustomerModel.example,
      isRated: false,
      qrCodeUrl: "https://example.com/qr.png",
      festivalInvoice: "INV-2024-001",
      status: AllOrdersStatusTypes.newType,
      price: "250",
      createdAt: DateTime.now(),
      event: EventDetailsEntity.example,
      taxPrice: "15",
      totalIncludesTax: "265",
    );
  }
}

class CustomerModel {
  final int id;
  final String name;
  final String phone;
  CustomerModel({
    required this.id,
    required this.name,
    required this.phone,
  });
  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'],
      name: json['name'],
      phone: json['mobile'],
    );
  }
  // implement example
  static CustomerModel get example {
    return CustomerModel(
      id: 101,
      name: "أحمد محمد",
      phone: "0551234567",
    );
  }
}

class DeliveryDetails {
  final bool insideOfAbha;
  final String addressDetails;
  final LatLng geoLatLng;
  final String geoAddress;

  DeliveryDetails({
    required this.insideOfAbha,
    required this.addressDetails,
    required this.geoLatLng,
    required this.geoAddress,
  });
  // example
  static DeliveryDetails get example {
    return DeliveryDetails(
      insideOfAbha: true,
      addressDetails: 'الرياض، المملكة العربية السعودية',
      geoLatLng: const LatLng(37.422, -122.084),
      geoAddress: 'حي المنسك، شارع الأمير سلطان، أبها',
    );
  }

  factory DeliveryDetails.fromJson(Map<String, dynamic> json) {
    return DeliveryDetails(
      insideOfAbha: json['delivery_type'] != 'outside_city',
      addressDetails: json['address'],
      geoLatLng: LatLng(
          double.parse("${json['lat']}"), double.parse("${json['lng']}")),
      geoAddress: json['address'],
    );
  }
}
