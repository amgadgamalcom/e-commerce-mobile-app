class GetOffersParams {
  final bool? location;
  final int? categoryId;
  const GetOffersParams({
    this.categoryId,
    this.location,
  });
  GetOffersParams copyWith({
    int? categoryId,
    bool? location,
  }) {
    return GetOffersParams(
      location: location ?? this.location,
      categoryId: categoryId ?? this.categoryId,
    );
  }

  @override
  String toString() {
    return 'GetEventsParams()';
  }

  Map<String, dynamic>? toMap() {
    final Map<String, dynamic> output = {};
    if (location != null) {
      output.addAll({"closest_location": location});
    }
    if (location != null) {
      output.addAll({"category_id": categoryId});
    }

    return output;
  }

  // implement from json
  factory GetOffersParams.fromJson(Map<String, dynamic> json) {
    return GetOffersParams(
        location: json["closest_location"], categoryId: json["category_id"]);
  }
}
