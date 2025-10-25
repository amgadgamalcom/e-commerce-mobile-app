import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/common/domain/use_cases/send_rate_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RateDialogCubit extends Cubit<Async> {
  RateDialogCubit() : super(const Async.initial());
  final SendRateUseCase _sendRateUseCase = injector();
  Future<void> sendRate(RateParams params) async {
    emit(const Async.loading());
    final result = await _sendRateUseCase(params);
    result.fold(
      (f) {
        emit(Async.failure(f));
      },
      (_) {
        emit(const Async.successWithoutData());
      },
    );
    // await Future.delayed(const Duration(seconds: 1));
    // emit(const Async.successWithoutData());
  }

  @override
  void emit(Async state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
