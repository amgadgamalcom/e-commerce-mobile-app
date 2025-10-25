import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_cubit.dart';
import 'package:balacona/src/offers/data/repository/offers_repo_impl.dart';
import 'package:balacona/src/offers/domain/entities/get_offer_params_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_entity.dart';
import 'package:balacona/src/offers/domain/entities/offers_state_entity.dart';
import 'package:balacona/src/offers/domain/use_cases/get_offer_status_use_case.dart';
import 'package:balacona/src/offers/domain/use_cases/toggle_favorite_offer_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OffersStatusCubit extends Cubit<Async<OffersStateEntity>> {
  final GetOfferStatusUseCase _getOfferStatusUseCase = injector();
  OffersStatusCubit() : super(const Async.initial());

  void getStatus() async {
    emit(const Async.loading());
    final results = await _getOfferStatusUseCase(NoParams());
    results.fold((failure) {
      emit(Async.failure(failure));
    }, (success) {
      emit(Async.success(success));
    });
  }

  @override
  void emit(Async<OffersStateEntity> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}

class OffersCardCubit extends Cubit<Async<String>> {
  OffersCardCubit() : super(const Async.initial());
  final ToggleFavoriteOfferUseCase _toggleFavoriteOfferUseCase =
      ToggleFavoriteOfferUseCase(
    OffersRepoImpl(injector()),
  );

  void toggleFavoriteOffer(int id) async {
    emit(const Async.loading());
    final results = await _toggleFavoriteOfferUseCase(id);
    results.fold((failure) {
      emit(Async.failure(failure));
    }, (success) {
      emit(
        Async.success(success),
      );
    });
  }
}

class OffersDataCubit extends PaginatedCubit<OffersEntity> {
  OffersDataCubit()
      : super(
          endpoint: "offers",
          fromJson: (e) => OffersEntity.fromJson(e),
          queryParameters: const GetOffersParams().toMap(),
        );
  void setParams(GetOffersParams params) {
    queryParameters = params.toMap();
    loadInitial();
  }

  GetOffersParams getParams() {
    return GetOffersParams.fromJson(queryParameters ?? {});
  }
}
