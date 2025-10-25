import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/authentication/domain/use_case/update_name_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditNameCubit extends Cubit<Async> {
  EditNameCubit() : super(const Async.initial());
  final UpdateNameUseCase _updateNameUseCase = injector();
  Future<void> updateName(String params) async {
    emit(const Async.loading());
    final result = await _updateNameUseCase(params);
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
