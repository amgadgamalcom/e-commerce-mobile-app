class ProductFilterDataEntity {
  final List<ProductCategory> productCategories;
  final PriceRange priceRange;

  ProductFilterDataEntity({
    required this.productCategories,
    required this.priceRange,
  });

  factory ProductFilterDataEntity.fromJson(Map<String, dynamic> json) {
    final categoriesJson = json['ProductCategories'] as List;
    final List<ProductCategory> categories = categoriesJson
        .map((categoryJson) => ProductCategory.fromJson(categoryJson))
        .toList();

    return ProductFilterDataEntity(
      productCategories: categories,
      priceRange: PriceRange.fromJson(json['price_range']),
    );
  }

  Map<String, dynamic> toJson() => {
        'ProductCategories': productCategories.map((e) => e.toJson()).toList(),
        'price_range': priceRange.toJson(),
      };
}

class ProductCategory {
  final int id;
  final String name;
  final String nameAr;
  final String nameEn;
  final bool isActive;
  final DateTime createdAt;

  ProductCategory({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.nameEn,
    required this.isActive,
    required this.createdAt,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) {
    return ProductCategory(
      id: json['id'],
      name: json['name'],
      nameAr: json['name_ar'],
      nameEn: json['name_en'],
      isActive: json['is_active'] == 1,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'name_ar': nameAr,
        'name_en': nameEn,
        'is_active': isActive ? 1 : 0,
        'created_at': createdAt.toIso8601String(),
      };
}

class PriceRange {
  final double lowestPrice;
  final double highestPrice;

  PriceRange({
    required this.lowestPrice,
    required this.highestPrice,
  });

  factory PriceRange.fromJson(Map<String, dynamic> json) {
    return PriceRange(
      lowestPrice: double.parse(json['lowest_price']),
      highestPrice: double.parse(json['highest_price']),
    );
  }

  Map<String, dynamic> toJson() => {
        'lowest_price': lowestPrice.toStringAsFixed(2),
        'highest_price': highestPrice.toStringAsFixed(2),
      };
}
