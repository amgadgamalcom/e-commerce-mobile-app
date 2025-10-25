class OfferPackageDetailsEntity {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final int duration;
  final String price;
  final String packageVat;
  final String packageVatCalculated;
  final num total;
  final String features;

  OfferPackageDetailsEntity({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.duration,
    required this.price,
    required this.packageVat,
    required this.packageVatCalculated,
    required this.total,
    required this.features,
  });

  factory OfferPackageDetailsEntity.fromJson(Map<String, dynamic> json) {
    return OfferPackageDetailsEntity(
      id: json['id'],
      name: json['name'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      duration: json['duration'],
      price: json['price'],
      packageVat: json['package_vat'],
      packageVatCalculated:
          "${double.parse(json["price"]) * (int.parse(json["package_vat"]) / 100)}",
      total: json['total'],
      features: json['features'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'name_ar': nameAr,
      'name_en': nameEn,
      'duration': duration,
      'price': price,
      'package_vat': packageVat,
      'total': total,
      'features': features,
    };
  }
}
