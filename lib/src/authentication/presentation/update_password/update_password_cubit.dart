import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';

class UpdatePasswordCubit extends Cubit<Async<void>> {
  UpdatePasswordCubit() : super(const Async.initial());

  // final UpdateNameUseCase _updatePasswordUseCase = injector();

  // void updatePassword(UpdatePasswordParams params) async {
  //   emit(const Async.loading());
  //   final result = await _updatePasswordUseCase(params);
  //   result.fold(
  //     (failure) {
  //       emit(Async.failure(failure));
  //     },
  //     (_) {
  //       emit(const Async.successWithoutData());
  //     },
  //   );
  //   emit(const Async.initial());
  // }

  @override
  void emit(Async<void> state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
