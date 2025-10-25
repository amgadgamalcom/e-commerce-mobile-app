import 'package:equatable/equatable.dart';

class OffersEntity extends Equatable {
  final int id;
  final String name;
  final String image;
  final String price;
  final OfferProvider provider;
  final bool isFavorite;
  final String categoryName;
  final String location;

  const OffersEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.provider,
    required this.categoryName,
    required this.isFavorite,
    required this.location,
  });

  factory OffersEntity.fromJson(Map<String, dynamic> json) {
    return OffersEntity(
      id: json['id'] ?? 1,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
      price: json['price'] ?? "",
      categoryName: json['category']["name"] ?? "",
      provider: OfferProvider.fromJson(json['provider']),
      isFavorite: json['is_favorite'] ?? false,
      location: json['address'] ?? "",
    );
  }

  static OffersEntity get example => OffersEntity(
        id: 1,
        name: "احتفالية",
        categoryName: "",
        image:
            "https://images.unsplash.com/photo-1579546929662-711aa81148cf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8Y29sb3JmdWwlMjBiYWNrZ3JvdW5kfGVufDB8fDB8fHww",
        price: "20",
        provider: OfferProvider.example,
        isFavorite: false,
        location: "حي المنسك، شارع الأمير سلطان، أبها",
      );

  // implement copyWith
  OffersEntity copyWith({
    int? id,
    String? name,
    String? image,
    String? price,
    OfferProvider? provider,
    bool? isFavorite,
    String? categoryName,
    String? location,
  }) {
    return OffersEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      provider: provider ?? this.provider,
      isFavorite: isFavorite ?? this.isFavorite,
      categoryName: categoryName ?? this.categoryName,
      location: location ?? this.location,
    );
  }

  @override
  String toString() {
    return 'EventsEntity(id: $id, name: $name, image: $image, price: $price, sponsor: $provider, isFavorite: $isFavorite, location: $location)';
  }

  @override
  List<Object?> get props =>
      [id, name, image, price, provider, isFavorite, location];
}

class OfferProvider {
  final int id;
  final String name;

  OfferProvider({required this.id, required this.name});

  factory OfferProvider.fromJson(Map<String, dynamic> json) {
    return OfferProvider(
      id: json['id'],
      name: json['name'],
    );
  }
  // implement example
  static OfferProvider get example {
    return OfferProvider(id: 0, name: "name");
  }
}
