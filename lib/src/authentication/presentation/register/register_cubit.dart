import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/authentication/domain/use_case/register_use_case.dart';

typedef RegisterState = Async<void>;

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const Async.initial());

  final RegiserUseCase _registerUseCase = injector();


  void register(RegisterParams params) async {
    emit(const Async.loading());
    final result = await _registerUseCase(params);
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
  void emit(RegisterState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
