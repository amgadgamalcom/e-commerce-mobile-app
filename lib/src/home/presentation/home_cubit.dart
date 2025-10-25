import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/home/domain/use_cases/get_home_data_use_case.dart';
import 'package:balacona/src/home/domain/use_cases/send_location_use_case.dart';
import 'package:balacona/src/home/presentation/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState());
  final GetHomeDataUseCase _getHomeDataUseCase = injector();
  final SendLocationUseCase _sendLocationUseCase = injector();

  Future<void> getHomeData() async {
    emit(
      state.copyWith(
        banners: const Async.loading(),
        mainCategories: const Async.loading(),
        mainProducts: const Async.loading(),
      ),
    );
    final res = await _getHomeDataUseCase(null);
    res.fold(
      (failure) {
        emit(
          state.copyWith(
            banners: Async.failure(failure),
            mainCategories: Async.failure(failure),
            mainProducts: Async.failure(failure),
          ),
        );
      },
      (data) async {
        emit(
          state.copyWith(
            banners: Async.success(data.banners),
            mainCategories: Async.success(data.mainCategories),
            mainProducts: Async.success(data.mainProducts),
          ),
        );
      },
    );
  }

  void changeCurrentPageIndex(int index) {
    emit(state.copyWith(currentPage: index));
  }

  int get currentPageIndex {
    return state.currentPage;
  }

  Future<void> sendLocation(LatLng params) async {
    await _sendLocationUseCase(params);
  }

  @override
  void emit(HomeState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
