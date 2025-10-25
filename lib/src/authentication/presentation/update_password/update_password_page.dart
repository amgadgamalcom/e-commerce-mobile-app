import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_loading_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/password_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/presentation/update_password/update_password_cubit.dart';
import 'package:balacona/src/authentication/presentation/widgets/authentication_header_widget.dart';

class StudentUpdatePasswordPage extends StatefulWidget {
  const StudentUpdatePasswordPage({super.key});

  @override
  State<StudentUpdatePasswordPage> createState() =>
      _StudentUpdatePasswordPageState();
}

class _StudentUpdatePasswordPageState extends State<StudentUpdatePasswordPage> {
  final oldPassword = TextEditingController();
  final newPassword = TextEditingController();
  final confirmNewPassword = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void onSave() {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {
      // final params = UpdatePasswordParams(
      //   password: newPassword.text,
      //   oldPassword: oldPassword.text,
      //   passwordConfirmation: confirmNewPassword.text,
      // );
      // context.read<UpdatePasswordCubit>().updatePassword(params);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: BlocListener<UpdatePasswordCubit, Async<void>>(
        listener: (context, state) {
          if (state.isLoading) {
            AppLoadingWidget.overlay();
          } else if (state.isSuccess) {
            AppToasts.success(context,
                message: appLocalizer.passwordResetSuccessMessage);
            Navigator.of(context).popUntil((route) => route.isFirst);
            AppAuthenticationBloc.of(context).add(LoggedOutEvent());
          } else if (state.isFailure) {
            AppLoadingWidget.removeOverlay();
            AppToasts.error(context, message: state.errorMessage ?? '');
          }
        },
        child:Scaffold(
          appBar:  AppBar(
            backgroundColor: AppColors.backgroundColor,
            title: Text(appLocalizer.updatePassword),
          ),
          // title: appLocalizer.updatePassword,
          body: Column(
            children: [
              AuthenticationHeaderWidget(
                hasLogo: false,
                subHeader: appLocalizer.enterStrongPassword,
              ),
              const SizedBox(height: 32),
              PasswordField(
                controller: oldPassword,
                labelText: appLocalizer.currentPassword,
              ),
              PasswordField(
                controller: newPassword,
                labelText: appLocalizer.newPassword,
              ),
              PasswordField(
                controller: confirmNewPassword,
                labelText: appLocalizer.confirmPassword,
                validator: (text) =>
                    Validator(text).confirmPasswordValidator(newPassword.text),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.2),
              AppButton(
                text: appLocalizer.save,
                onPressed: onSave,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
