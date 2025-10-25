import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/authentication/domain/use_case/login_use_case.dart';

class LoginCubit extends Cubit<Async> {
  LoginCubit() : super(const Async.initial());

  final LoginUseCase _loginUseCase = injector();
  final VerifyOtpUseCase _verifyOtpUseCase = injector();

  void logIn(LoginParams params) async {
    emit(const Async.loading());
    final result = await _loginUseCase(params);
    result.fold(
      (failer) {
        emit(Async.failure(failer));
      },
      (data) {
        emit(const Async.successWithoutData());
      },
    );
  }

  void verifyOTP(VerifyOtpParams params) async {
    emit(const Async.loading());
    final result = await _verifyOtpUseCase(params);
    result.fold(
      (failer) {
        emit(Async.failure(failer));
      },
      (data) {
        emit(Async.success(data));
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
