
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_loading_widget.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/presentation/complete_reqister/complete_register_cubit.dart';
import 'package:balacona/src/authentication/presentation/complete_reqister/widgets/complete_register_success_bottom_sheet.dart';
import 'package:balacona/src/authentication/presentation/widgets/authentication_stepper.dart';

part 'steps/first_step.dart';

class CompleteRegisterPage extends StatefulWidget {
  const CompleteRegisterPage({super.key});

  @override
  State<CompleteRegisterPage> createState() =>
      _CompleteRegisterPageState();
}

class _CompleteRegisterPageState
    extends State<CompleteRegisterPage> {
  String? avatar;

  final formKey = GlobalKey<FormState>();

void onCompleteRegisterSuccess() {
    Navigator.of(context)
        .popUntil((route) => route.settings.name == AppRoutes.login);
    CompleteRegisterSuccessBottomSheet.show(context);
  }

  void _onPop() {
    if (mounted) {
      context.read<CompleteRegisterCubit>().onPop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop == false) {
          _onPop();
        }
      },
      child: BlocListener<CompleteRegisterCubit,
          CompleteRegisterState>(
        listener: (context, state) {
          if (state.saveState.isLoading) {
            AppLoadingWidget.overlay();
          } else if (state.saveState.isSuccess) {
            onCompleteRegisterSuccess();
          } else if (state.saveState.isFailure) {
            AppLoadingWidget.removeOverlay();
            AppToasts.error(context,
                message: state.saveState.errorMessage ?? '');
          }
        },
        child: BlocSelector<CompleteRegisterCubit,
            CompleteRegisterState, int>(
          selector: (state) {
            return state.stepIndex;
          },
          builder: (context, stepIndex) {
            return Scaffold(
                appBar: AppBar(
                  backgroundColor: AppColors.backgroundColor,
                  leading: BackButton(onPressed: _onPop),
                  actions: [
                    AuthenticationStepperWidget(currentStep: stepIndex + 2)
                  ],
                ),
                body: IndexedStack(
                  index: stepIndex,
                  children: [
                  //  Implement Steps Here
                  ],
                ));
          },
        ),
      ),
    );
  }
}
