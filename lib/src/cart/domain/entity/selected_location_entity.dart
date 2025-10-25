import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SelectedLocationEntity extends Equatable {
  final LatLng? latlng;
  final String? address;
  final bool outsideOfAbhaCity;
  const SelectedLocationEntity({
    this.address,
    this.latlng,
    this.outsideOfAbhaCity = true,
  });
  @override
  List<Object?> get props => [latlng, address, outsideOfAbhaCity];
  SelectedLocationEntity copyWith({
    LatLng? latlng,
    String? address,
    bool? outsideOfAbhaCity,
  }) {
    if (latlng != null) {
      final result = isInsideCalculations(latlng);
      outsideOfAbhaCity = !result;
    }
    return SelectedLocationEntity(
      latlng: latlng ?? this.latlng,
      address: address ?? this.address,
      outsideOfAbhaCity: outsideOfAbhaCity ?? this.outsideOfAbhaCity,
    );
  }

  bool isInsideCalculations(LatLng latlng) {
    const List<List<double>> polygon = [
      [18.305, 42.515],
      [18.300, 42.580],
      [18.250, 42.600],
      [18.200, 42.580],
      [18.180, 42.530],
      [18.200, 42.470],
      [18.250, 42.450],
      [18.295, 42.470],
      [18.305, 42.515],
    ];
    int i, j = polygon.length - 1;
    bool oddNodes = false;

    for (i = 0; i < polygon.length; i++) {
      final double xi = polygon[i][0], yi = polygon[i][1];
      final double xj = polygon[j][0], yj = polygon[j][1];

      if ((yi < latlng.longitude && yj >= latlng.longitude ||
              yj < latlng.longitude && yi >= latlng.longitude) &&
          (xi <= latlng.latitude || xj <= latlng.latitude)) {
        if (xi + (latlng.longitude - yi) / (yj - yi) * (xj - xi) <
            latlng.latitude) {
          oddNodes = !oddNodes;
        }
      }

      j = i;
    }

    return oddNodes;
  }
}
