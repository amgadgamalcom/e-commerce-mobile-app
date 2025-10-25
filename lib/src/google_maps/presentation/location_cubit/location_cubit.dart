import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:location/location.dart';

import '../../../../../core/core.dart';
import '../../../../../core/di/di.dart';
import '../../domain/models/address_entity.dart';
import '../../domain/use_cases/location/get_current_user_location.dart';

part 'location_state.dart';

@injectable
class LocationCubit extends Cubit<LocationState> {
  LocationCubit() : super(const LocationState.initial()) {
    _initUseCases();
  }

  late final GetCurrentUserLocationUseCase _getCurrentUserLocationUseCase;
  StreamSubscription<LocationData>? _locationSubscription;

  void _initUseCases() {
    _getCurrentUserLocationUseCase = injector();
  }

  void getLocationAddress() async {
    final result = await _getCurrentUserLocationUseCase();

    emit(state.copyWith(locationState: Async.success(result!)));
  }

  void startRealTimeLocationUpdates({bool? enable = false}) async {
    stopRealTimeLocationUpdates();

    final Location locationObj = Location()
      ..enableBackgroundMode(enable: enable)
      ..changeSettings(interval: 60000);

    locationObj.onLocationChanged.listen(
      (locationData) async {
        if (locationData.latitude != null && locationData.longitude != null) {
          final result = await _getCurrentUserLocationUseCase();

          emit(state.copyWith(
              locationState: Async.success(result!),
              heading: locationData.heading));
        }
      },
    );
  }

  void stopRealTimeLocationUpdates() {
    _locationSubscription?.cancel();
  }

  @override
  Future<void> close() {
    stopRealTimeLocationUpdates();
    return super.close();
  }

  @override
  void emit(LocationState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
