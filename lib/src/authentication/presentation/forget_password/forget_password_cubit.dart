import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/authentication/domain/use_case/forgot_password_use_case.dart';

class ForgetPasswordCubit extends Cubit<Async<void>> {
  ForgetPasswordCubit() : super(const Async.initial());

  final ForgotPasswordUseCase _forgotPasswordUseCase = injector();

  void forgetPassword(ForgotPasswordParams params) async {
    emit(const Async.loading());
    final result = await _forgotPasswordUseCase(params);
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
