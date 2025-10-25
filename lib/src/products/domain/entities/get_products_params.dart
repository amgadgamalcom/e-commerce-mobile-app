import 'package:balacona/src/products/domain/entities/product_filter_data_entity.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class GetProductsParams {
  ProductCategory? category;
  final FilterwithPrice? filterPrice;
  final SfRangeValues? rangeValues;
  final String? search;
  GetProductsParams({
    this.filterPrice,
    this.rangeValues,
    this.search,
    this.category,
  });
  GetProductsParams copyWith({
    int? categoryId,
    FilterwithPrice? filterPrice,
    bool? location,
    SfRangeValues? rangeValues,
    String? search,
    ProductCategory? category,
  }) {
    return GetProductsParams(
      filterPrice: filterPrice ?? this.filterPrice,
      rangeValues: rangeValues ?? this.rangeValues,
      search: search ?? this.search,
      category: category ?? this.category,
    );
  }

  @override
  String toString() {
    return 'GetEventsParams(filterPrice: $filterPrice)';
  }

  Map<String, dynamic>? toMap() {
    final Map<String, dynamic> output = {};
    if (filterPrice != null) {
      if (filterPrice == FilterwithPrice.highest) {
        output.addAll({"rating_filter": "highest"});
      } else if (filterPrice == FilterwithPrice.lowest) {
        output.addAll({"has_offer": true});
      }
    }
    if (rangeValues != null) {
      output.addAll({
        "price[min]": rangeValues!.start,
        "price[max]": rangeValues!.end,
      });
    }
    if (search != null) {
      output.addAll({
        "name": search,
      });
    }
    if (category != null) {
      output.addAll({
        "category": category!.toJson(),
        "product_category_id": category!.id,
      });
    }
    return output;
  }

  // implement from json
  factory GetProductsParams.fromJson(Map<String, dynamic> json) {
    return GetProductsParams(
      filterPrice: json["has_offer"] != null
          ? FilterwithPrice.lowest
          : FilterwithPrice.values.firstWhere(
              (e) => e.toString() == json["rating_filter"],
              orElse: () => FilterwithPrice.highest,
            ),
      search: json["name"],
      category: json["category"] != null
          ? ProductCategory.fromJson(json["category"])
          : null,
      rangeValues: json["price[min]"] != null && json["price[max]"] != null
          ? SfRangeValues(
              json["price[min]"].toDouble(),
              json["price[max]"].toDouble(),
            )
          : null,
    );
  }
}

enum FilterwithPrice {
  highest,
  lowest;

  @override
  String toString() {
    switch (this) {
      case highest:
        return "highest";
      case lowest:
        return "lowest";
    }
  }
}
