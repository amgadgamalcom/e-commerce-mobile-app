import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OfferDetailsEntity extends Equatable {
  final int? id;
  final String? title;
  final String? image;
  final String? description;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? address;
  final String? categoryName;
  final OfferProvider? providerName;
  final LatLng? latLng;
  final bool? isFavorite;

  const OfferDetailsEntity({
    this.id,
    this.title,
    this.image,
    this.description,
    this.startDate,
    this.endDate,
    this.address,
    this.categoryName,
    this.providerName,
    this.latLng,
    this.isFavorite = false,
  });

  // implement copyWith
  OfferDetailsEntity copyWith({
    int? id,
    String? title,
    String? image,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    String? address,
    String? categoryName,
    OfferProvider? providerName,
    LatLng? latLng,
    bool? isFavorite,
  }) {
    return OfferDetailsEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      image: image ?? this.image,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      address: address ?? this.address,
      categoryName: categoryName ?? this.categoryName,
      providerName: providerName ?? this.providerName,
      latLng: latLng ?? this.latLng,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  static OfferDetailsEntity get example {
    return OfferDetailsEntity(
      id: 1,
      title: 'خصم 20% الصيف على الألعاب المائية',
      image:
          'https://images.unsplash.com/photo-1579546929662-711aa81148cf?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NHx8Y29sb3JmdWwlMjBiYWNrZ3JvdW5kfGVufDB8fDB8fHww',
      description:
          'استمتع بيوم مليء بالمرح والألوان مع فعاليات تناسب جميع أفراد العائلة!يتضمن المهرجان عروضًا حية، ألعابًا ترفيهية مع من تحب أكشاك طعام متنوعة، ومسابقات للأطفال، ضمن أجواء آمنة ومبهجة.',
      startDate: DateTime.now(),
      endDate: DateTime.now(),
      address: 'حي المنسك، شارع الأمير سلطان، أبها',
      categoryName: 'مراكز ترفيهية / ألعاب مائية',
      providerName: OfferProvider.example,
    );
  }

  factory OfferDetailsEntity.fromJson(Map<String, dynamic> json) {
    return OfferDetailsEntity(
      id: json['id'] as int,
      title: json['name'] as String?,
      image: json['image'] as String?,
      description: json['description'] as String?,
      startDate: DateTime.parse(json["start_date"]),
      endDate: DateTime.parse(json["end_date"]),
      address: json['address'] as String?,
      categoryName: json["category"]['name'] as String?,
      latLng: LatLng(json["lat"], json["lng"]),
      providerName: OfferProvider.fromJson(json["provider"]),
      isFavorite: json["is_favorite"],
    );
  }
  @override
  List<Object?> get props => [
        id,
        title,
        image,
        description,
      ];
}
