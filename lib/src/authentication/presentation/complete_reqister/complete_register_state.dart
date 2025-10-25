part of 'complete_register_cubit.dart';

class CompleteRegisterState extends Equatable {
  final Async<void> saveState;
  // final TeacherCompleteRegisterParamsFirstStep firstStep;
  // final TeacherCompleteRegisterParamsSecondStep secondStep;
  final int stepIndex;

  const CompleteRegisterState({
    required this.saveState,
    // required this.firstStep,
    // required this.secondStep,
    required this.stepIndex,
  });

  const CompleteRegisterState.initial()
      : this(
          saveState: const Async.initial(),
          // firstStep: TeacherCompleteRegisterParamsFirstStep.initial(),
          // secondStep: TeacherCompleteRegisterParamsSecondStep.initial(),
          stepIndex: 0,
        );

  CompleteRegisterState copyWith({
    final Async<void>? saveState,
    // final TeacherCompleteRegisterParamsFirstStep? firstStep,
    // final TeacherCompleteRegisterParamsSecondStep? secondStep,
    final int? stepIndex,
  }) {
    return CompleteRegisterState(
      saveState: saveState ?? this.saveState,
      // firstStep: firstStep ?? this.firstStep,
      stepIndex: stepIndex ?? this.stepIndex,
      // secondStep: secondStep ?? this.secondStep,
    );
  }

  @override
  List<Object?> get props => [
        stepIndex,
        saveState,
        // firstStep,
        // secondStep,
      ];
}
