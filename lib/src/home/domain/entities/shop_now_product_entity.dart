import 'package:equatable/equatable.dart';

class ShopNowProductEntity extends Equatable {
  final int id;
  final bool favorite;
  final String image;
  final String name;
  final String price;
  final String? discountPrice;
  final num rating;
  final String categoryName;
  final String shareUrl;

  const ShopNowProductEntity({
    required this.id,
    required this.favorite,
    required this.image,
    required this.name,
    required this.price,
    required this.discountPrice,
    required this.rating,
    required this.categoryName,
    required this.shareUrl,
  });
  static ShopNowProductEntity get example => const ShopNowProductEntity(
        id: 1,
        favorite: false,
        image:
            'https://img.freepik.com/premium-photo/smartphone-balancing-with-pink-background_23-2150271746.jpg?semt=ais_hybrid&w=740',
        name: 'هاتف ذكي برو ماكس',
        price: "20",
        discountPrice: "20",
        rating: 4.5,
        categoryName: 'الكترونيات',
        shareUrl: "",
      );
  @override
  List<Object?> get props => [
        id,
        favorite,
        image,
        name,
        price,
        discountPrice,
        rating,
        categoryName,
        shareUrl,
      ];
  // implement copyWith
  ShopNowProductEntity copyWith({
    int? id,
    bool? favorite,
    String? image,
    String? name,
    String? price,
    String? discountPrice,
    num? rating,
    String? categoryName,
    String? shareUrl,
  }) {
    return ShopNowProductEntity(
      id: id ?? this.id,
      favorite: favorite ?? this.favorite,
      image: image ?? this.image,
      name: name ?? this.name,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      rating: rating ?? this.rating,
      categoryName: categoryName ?? this.categoryName,
      shareUrl: shareUrl ?? this.shareUrl,
    );
  }

  /// implment from json
  factory ShopNowProductEntity.fromJson(Map<String, dynamic> json) {
    return ShopNowProductEntity(
      id: json['id'] ?? 0,
      favorite: json['is_favorite'] ?? false,
      image: (json['main_image'] ?? json["image"]) ?? "",
      name: json['name'] ?? "",
      price: json['price']?["original"]?.toString() ?? "",
      discountPrice: json['price']?["current"] != json['price']?["original"]
          ? json['price']["current"].toString()
          : null,
      rating: json['average_rating'] ?? 0,
      categoryName:
          (json['product_category_id']?["name"] ?? json["category"]) ?? "",
      shareUrl: json["share_url"] ?? "",
    );
  }
}
