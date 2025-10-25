import 'package:balacona/src/home/domain/entities/shop_now_product_entity.dart';
import 'package:balacona/src/products/domain/entities/product_details_entity.dart';

class CartEntity {
  final List<CartItem> data;
  final int cartCount;
  final PriceData priceData;

  CartEntity({
    required this.data,
    required this.cartCount,
    required this.priceData,
  });

  factory CartEntity.fromJson(Map<String, dynamic> json) {
    return CartEntity(
      data: (json['data'] as List).map((e) => CartItem.fromJson(e)).toList(),
      cartCount: json['cart_count'],
      priceData: PriceData.fromJson(json['price_data']),
    );
  }
}

class CartItem {
  final int id;
  final SystemStore systemStore;
  final int quantity;
  final ShopNowProductEntity product;
  final DateTime createdAt;

  CartItem({
    required this.id,
    required this.systemStore,
    required this.quantity,
    required this.product,
    required this.createdAt,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      systemStore: SystemStore.fromJson(json['system_store']),
      quantity: json['quantity'],
      product: ShopNowProductEntity.fromJson(json['product']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }
  // implement example
  static CartItem get example {
    return CartItem(
      id: 1,
      systemStore: SystemStore.example,
      quantity: 1,
      product: ShopNowProductEntity.example,
      createdAt: DateTime.now(),
    );
  }
}

class PriceData {
  final num subtotalWithoutVat;
  final num vatPercent;
  final num totalWithVat;
  final num outsideDeliveryFee;
  final num insideDeliveryFee;

  PriceData({
    required this.subtotalWithoutVat,
    required this.vatPercent,
    required this.totalWithVat,
    required this.insideDeliveryFee,
    required this.outsideDeliveryFee,
  });

  factory PriceData.fromJson(Map<String, dynamic> json) {
    return PriceData(
      subtotalWithoutVat: json['subtotal_without_vat'],
      vatPercent: json['vat_percent'],
      totalWithVat: json['total_with_vat'],
      outsideDeliveryFee: json["outside_delivery_fee"],
      insideDeliveryFee: json["inside_delivery_fee"],
    );
  }
}
