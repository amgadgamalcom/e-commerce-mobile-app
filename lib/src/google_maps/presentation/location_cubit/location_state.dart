part of 'location_cubit.dart';

class LocationState extends Equatable {
  final Async<MapAddressEntity> locationState;
  final double heading;

  const LocationState({
    required this.locationState,
    required this.heading,
  });
  const LocationState.initial()
      : this(
          locationState: const Async.initial(),
          heading: 0,
        );

  LocationState copyWith({
    Async<MapAddressEntity>? locationState,
    double? heading,
  }) {
    return LocationState(
      locationState: locationState ?? this.locationState,
      heading: heading ?? this.heading,
    );
  }

  @override
  List<Object?> get props => [
        locationState,
        heading,
      ];
}
