import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/providers/domain/use_cases/get_provider_details_use_case.dart';
import 'package:balacona/src/providers/domain/use_cases/share_provider_use_case.dart';
import 'package:balacona/src/providers/domain/use_cases/toggle_provider_favorite_use_case.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_page.dart';
import 'package:balacona/src/providers/presentation/provider_details/provider_details_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProviderDetailsCubit extends Cubit<ProviderDetailsState> {
  ProviderDetailsCubit() : super(const ProviderDetailsState());
  final GetProviderDetailsUseCase _getProviderDetailsUseCase = injector();
  final GetCenterDetailsUseCase _getCenterDetailsUseCase = injector();
  final ToggleProviderFavoriteUseCase _toggleProviderFavoriteUseCase =
      injector();
  final ShareProviderUseCase _shareProviderUseCase = injector();
  void getProviderDetails(int providerID, ProviderDisplayMode mode) async {
    emit(state.copyWith(providerDetails: const Async.loading()));
    if (mode == ProviderDisplayMode.normalMode) {
      final result = await _getProviderDetailsUseCase(providerID);
      result.fold(
        (l) => emit(state.copyWith(providerDetails: Async.failure(l))),
        (r) => emit(state.copyWith(providerDetails: Async.success(r))),
      );
    } else {
      final result = await _getCenterDetailsUseCase(providerID);
      result.fold(
        (l) => emit(state.copyWith(providerDetails: Async.failure(l))),
        (r) => emit(state.copyWith(providerDetails: Async.success(r))),
      );
    }
  }

  void getProviderDetailsWithoutLoading(int providerID) async {
    final result = await _getProviderDetailsUseCase(providerID);
    result.fold(
      (l) => emit(state.copyWith(providerDetails: Async.failure(l))),
      (r) => emit(state.copyWith(providerDetails: Async.success(r))),
    );
  }

  void toggleFavorite(int providerID) async {
    emit(
      state.copyWith(
        providerDetails: Async.success(state.providerDetails.data!.copyWith(
          isFavorite: !state.providerDetails.data!.isFavorite,
        )),
      ),
    );
    final result = await _toggleProviderFavoriteUseCase(providerID);
    result.fold(
      (l) {},
      (r) async {
        getProviderDetailsWithoutLoading(providerID);
      },
    );
  }

  void shareProvider(int providerID) async {
    final result = await _shareProviderUseCase(providerID);
    result.fold(
      (l) {},
      (r) async {
        getProviderDetailsWithoutLoading(providerID);
      },
    );
  }

  @override
  void emit(ProviderDetailsState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
