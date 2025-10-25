import 'package:syncfusion_flutter_sliders/sliders.dart';

class GetEventsParams {
  final String? search;
  final FilterwithPrice? filterPrice;
  final bool? location;
  final SfRangeValues? rangeValues;
  const GetEventsParams({
    this.search,
    this.filterPrice,
    this.location,
    this.rangeValues,
  });
  GetEventsParams copyWith({
    String? search,
    int? categoryId,
    FilterwithPrice? filterPrice,
    bool? location,
    SfRangeValues? rangeValues,
  }) {
    return GetEventsParams(
      search: search ?? this.search,
      filterPrice: filterPrice ?? this.filterPrice,
      location: location ?? this.location,
      rangeValues: rangeValues ?? this.rangeValues,
    );
  }

  @override
  String toString() {
    return 'GetEventsParams(filterPrice: $filterPrice, location: $location)';
  }

  Map<String, dynamic>? toMap() {
    final Map<String, dynamic> output = {};
    if (search != null && search?.isNotEmpty == true) {
      output.addAll({"name": search});
    }
    if (filterPrice != null) {
      output.addAll({"rating_filter": filterPrice.toString()});
    }
    if (location != null) {
      output.addAll({"closest_location": location});
    }
    if (rangeValues != null) {
      output.addAll({
        "price[min]": rangeValues!.start,
        "price[max]": rangeValues!.end,
      });
    }
    return output;
  }

  // implement from json
  factory GetEventsParams.fromJson(Map<String, dynamic> json) {
    return GetEventsParams(
      search: json["name"],
      filterPrice: json["rating_filter"] != null
          ? FilterwithPrice.values.firstWhere(
              (e) => e.toString() == json["rating_filter"],
            )
          : null,
      location: json["closest_location"],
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
