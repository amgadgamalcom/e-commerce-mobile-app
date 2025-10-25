import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/password_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/domain/use_case/reset_password_use_case.dart';
import 'package:balacona/src/authentication/presentation/reset_password/reset_password_cubit.dart';
import 'package:balacona/src/authentication/presentation/widgets/authentication_header_widget.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key,});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void onSave() {
    final bool isValid = formKey.currentState?.validate() ?? false;
    if (isValid) {
      context.read<ResetPasswordCubit>().resetPassword(
            ResetPasswordParams(
              password: newPasswordController.text,
              passwordConfirmation: confirmPasswordController.text,
            ),
          );
    }
  }

  void onResetSuccess() {
    
    
        Navigator.popUntil(
            context, (route) => route.settings.name == AppRoutes.login);
    
    
    
    
    
    
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordCubit, Async<void>>(
      listener: (context, state) {
        if (state.isSuccess) {
          onResetSuccess();
          AppToasts.success(context,
              message: appLocalizer.passwordResetSuccessMessage);
        } else if (state.isFailure) {
          AppToasts.error(context, message: state.errorMessage ?? '');
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                AuthenticationHeaderWidget(
                  header:
                      Text.rich(TextSpan(text: appLocalizer.changePassword)),
                  subHeader: appLocalizer.enterStrongPassword,
                ),
                const SizedBox(height: 24),
              
                    PasswordField(
                      controller: newPasswordController,
                      labelText: appLocalizer.newPassword,
                    ),
                    PasswordField(
                      controller: confirmPasswordController,
                      labelText: appLocalizer.confirmPassword,
                      validator: (text) => Validator(text)
                          .confirmPasswordValidator(newPasswordController.text),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * .2),
                    BlocBuilder<ResetPasswordCubit, Async<void>>(
                      builder: (context, state) {
                        return AppButton(
                          text: appLocalizer.save,
                          isLoading: state.isLoading,
                          onPressed: onSave,
                        );
                      },
                    ),
               
              ],
            ),
          ),
        ),
      ),
    );
  }
}
