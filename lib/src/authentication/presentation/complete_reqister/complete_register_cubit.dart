import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/authentication/domain/use_case/complete_register_use_case.dart';

part 'complete_register_state.dart';

class CompleteRegisterCubit extends Cubit<CompleteRegisterState> {
  CompleteRegisterCubit() : super(const CompleteRegisterState.initial());

  final CompleteRegisterUseCase _completeRegister = injector();

  void complate() async {
    emit(state.copyWith(saveState: const Async.loading()));
    final params = CompleteRegisterParams();
    final result = await _completeRegister(params);
    result.fold(
      (failer) {
        emit(state.copyWith(saveState: Async.failure(failer)));
      },
      (_) {
        emit(state.copyWith(saveState: const Async.successWithoutData()));
      },
    );
    emit(state.copyWith(saveState: const Async.initial()));
  }

  // void onNext() {
  //   final int currentPage = state.stepIndex;
  //   if (currentPage == 0) {
  //     final bool isValidForm =
  //         state.firstStep.formKey.currentState?.validate() ?? false;
  //     if (isValidForm) {
  //       emit(state.copyWith(stepIndex: currentPage + 1));
  //     }
  //   } else if (currentPage == 1) {
  //     final bool isValidForm =
  //         state.secondStep.formKey.currentState?.validate() ?? false;
  //     if (isValidForm) {
  //       complate();
  //     }
  //   }
  // }

  // void updateFirstStep(TeacherCompleteRegisterParamsFirstStep params) {
  //   emit(state.copyWith(firstStep: params));
  // }

  // void updateSecondStep(TeacherCompleteRegisterParamsSecondStep params) {
  //   emit(state.copyWith(secondStep: params));
  // }

  void onPop(BuildContext context) {
    final bool isFirstPage = state.stepIndex == 0;

    if (isFirstPage) {
      if (context.mounted) {
        Navigator.pop(context);
      }
    } else {
      emit(state.copyWith(stepIndex: state.stepIndex - 1));
    }
  }

  @override
  void emit(CompleteRegisterState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
