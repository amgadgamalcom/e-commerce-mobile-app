import 'package:equatable/equatable.dart';

class MainCategoryEntity extends Equatable {
  final String label;
  final String image;
  final int id;
  const MainCategoryEntity({
    required this.label,
    required this.image,
    required this.id,
  });
  static MainCategoryEntity get example => const MainCategoryEntity(
        id: 0,
        label: "كافيهات",
        image:
            "https://birchwoodfurniture.ca/wp-content/uploads/2023/07/Modern-Living-Room-Furniture-Ideas-Hero-scaled.jpg",
      );
  @override
  List<Object?> get props => [
        label,
        id,
        image,
      ];

  factory MainCategoryEntity.fromJson(Map json) {
    return MainCategoryEntity(
      id: json["id"],
      label: json["name"],
      image: json["image"],
    );
  }
}
