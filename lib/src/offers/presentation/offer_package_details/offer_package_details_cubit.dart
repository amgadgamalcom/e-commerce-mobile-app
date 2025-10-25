import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/cart/domain/entity/payment_entity.dart';
import 'package:balacona/src/offers/domain/entities/offer_package_details_entity.dart';
import 'package:balacona/src/offers/domain/use_cases/get_offer_package_details_use_case.dart';
import 'package:balacona/src/offers/domain/use_cases/subscribe_now_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfferPackageDetailsCubit extends Cubit<Async<OfferPackageDetailsEntity>> {
  final GetOfferPackageDetailsUseCase _offerPackageDetailsUseCase = injector();
  OfferPackageDetailsCubit() : super(const Async.initial());
  void loadData() async {
    emit(const Async.loading());
    final results = await _offerPackageDetailsUseCase(NoParams());
    results.fold(
      (failure) {
        emit(Async.failure(failure));
      },
      (success) {
        emit(
          Async.success(success),
        );
      },
    );
  }

  @override
  void emit(Async<OfferPackageDetailsEntity> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}

class SubscribeNowCubit extends Cubit<Async<PaymentEntity>> {
  final SubscribeNowUseCase _subscribeNowUseCase = injector();
  SubscribeNowCubit() : super(const Async.initial());
  void subscribeNow() async {
    emit(const Async.loading());
    final results = await _subscribeNowUseCase(NoParams());
    results.fold((failure) {
      emit(Async.failure(failure));
    }, (success) {
      emit(Async.success(success));
    });
  }

  @override
  void emit(Async<PaymentEntity> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
