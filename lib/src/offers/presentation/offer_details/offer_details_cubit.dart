import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/offers/domain/entities/offer_details_entity.dart';
import 'package:balacona/src/offers/domain/use_cases/get_offer_details_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfferDetailsCubit extends Cubit<Async<OfferDetailsEntity>> {
  OfferDetailsCubit() : super(const Async.initial());
  final GetOfferDetailsUseCase _getOfferDetailsUseCase = injector();

  void getData(int offerID) async {
    emit(const Async.loading());
    final results = await _getOfferDetailsUseCase(offerID);
    results.fold((failure) {
      emit(Async.failure(failure));
    }, (data) {
      emit(Async.success(data));
    });
  }

  @override
  void emit(Async<OfferDetailsEntity> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
