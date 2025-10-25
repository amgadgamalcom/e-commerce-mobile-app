import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/authentication/domain/use_case/logout_use_case.dart';

class LogOutCubit extends Cubit<Async<void>> {
  LogOutCubit() : super(const Async.initial());

  final LogOutUseCase _logOutUseCase = injector();

  void logout() async {
    emit(const Async.loading());
    final result = await _logOutUseCase(NoParams());
    result.fold(
      (failer) {
        emit(Async.failure(failer));
      },
      (_) {
        emit(const Async.successWithoutData());
      },
    );
    emit(const Async.initial());
  }

  @override
  void emit(Async<void> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
