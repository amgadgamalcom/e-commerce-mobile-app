import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/authentication/domain/use_case/update_phone_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditPhoneCubit extends Cubit<Async> {
  EditPhoneCubit() : super(const Async.initial());
  final UpdatePhoneUseCase _updatePhoneUseCase = injector();

  Future<void> updatePhone(UpdatePhoneParams params) async {
    emit(const Async.loading());
    final result = await _updatePhoneUseCase(params);
    result.fold(
      (failure) {
        emit(Async.failure(failure));
      },
      (_) {
        emit(const Async.successWithoutData());
      },
    );
  }

  @override
  void emit(Async state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
