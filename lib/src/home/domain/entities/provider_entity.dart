import 'package:equatable/equatable.dart';

class ProviderEntity extends Equatable {
  final int id;
  final String image;
  final String name;
  final double rate;
  final double reviews;
  final String featuredTag;
  final String categoryName;

  const ProviderEntity({
    required this.id,
    required this.image,
    required this.name,
    required this.rate,
    required this.reviews,
    required this.featuredTag,
    required this.categoryName,
  });
  factory ProviderEntity.fromJson(Map json) => ProviderEntity(
        id: json["id"],
        name: json["name"],
        image: json["logo"],
        rate: double.tryParse("${json["average_rating"]}") ?? 0,
        reviews: double.tryParse("${json["ratings_count"]}") ?? 0,
        categoryName: json["category_id"]["name"],
        featuredTag: json["_featured_tag"],
      );

  static ProviderEntity get example => const ProviderEntity(
        id: 0,
        image:
            "https://birchwoodfurniture.ca/wp-content/uploads/2023/07/Modern-Living-Room-Furniture-Ideas-Hero-scaled.jpg",
        name: "تست",
        rate: 3.9,
        reviews: 150,
        featuredTag: "asd",
        categoryName: "asd",
      );
  @override
  List<Object?> get props => [
        id,
        image,
        name,
        rate,
        reviews,
        featuredTag,
        categoryName,
      ];
}
