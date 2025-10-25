import 'package:equatable/equatable.dart';

class EventsEntity extends Equatable {
  final int id;
  final String name;
  final String image;
  final String price;
  final EventSponsor sponsor;
  final bool isFavorite;
  final double rate;

  const EventsEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.sponsor,
    required this.isFavorite,
    required this.rate,
  });

  factory EventsEntity.fromJson(Map<String, dynamic> json) {
    return EventsEntity(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      image: json['image'] ?? "",
      price: json['price'] ?? "",
      sponsor: EventSponsor.fromJson(json['festival_provider'] ?? {}),
      isFavorite: json['is_favorite'] ?? false,
      rate: json['average_rating'].toDouble() ?? 0.0,
    );
  }

  static EventsEntity get example => EventsEntity(
      id: 0,
      name: "احتفالية",
      image:
          "https://images.unsplash.com/photo-1579546929662-711aa81148cf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8Y29sb3JmdWwlMjBiYWNrZ3JvdW5kfGVufDB8fDB8fHww",
      price: "20",
      sponsor: EventSponsor.example,
      isFavorite: false,
      rate: 4.5);

  @override
  String toString() {
    return 'EventsEntity(id: $id, name: $name, image: $image, price: $price, sponsor: $sponsor, isFavorite: $isFavorite, rate: $rate)';
  }

  EventsEntity copyWith({
    int? id,
    String? name,
    String? image,
    String? price,
    EventSponsor? sponsor,
    bool? isFavorite,
    double? rate,
  }) {
    return EventsEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      sponsor: sponsor ?? this.sponsor,
      isFavorite: isFavorite ?? this.isFavorite,
      rate: rate ?? this.rate,
    );
  }

  @override
  List<Object?> get props =>
      [id, name, image, price, sponsor, isFavorite, rate];
}

class EventSponsor {
  final int id;
  final String name;
  final String logo;

  EventSponsor({required this.id, required this.name, required this.logo});
  factory EventSponsor.fromJson(Map<String, dynamic> json) {
    return EventSponsor(
      id: json['id'] ?? 0,
      name: json['name'] ?? "",
      logo: json['logo'] ?? "",
    );
  }

  static EventSponsor get example => EventSponsor(
        id: 1,
        name: "مركز الرعاية",
        logo: "https://example.com/logo.png",
      );
}
