import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/intel_phone/phone_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/domain/use_case/forgot_password_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';
import 'package:balacona/src/authentication/presentation/forget_password/forget_password_cubit.dart';
import 'package:balacona/src/authentication/presentation/otp/otp_page.dart';
import 'package:balacona/src/authentication/presentation/widgets/authentication_header_widget.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key, });

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final formKey = GlobalKey<FormState>();
  IntelPhoneNumberEntity? phone;

  void _onSend() {
    final bool isValid = formKey.currentState?.validate() ?? false;
    if (isValid) {
      if (phone == null) {
        AppToasts.hint(context, message: appLocalizer.phoneFieldHint);
        return;
      } else if (phone != null) {
        context.read<ForgetPasswordCubit>().forgetPassword(
              ForgotPasswordParams(
                phone: phone!.getPhoneEntity,
               
              ),
            );
      }
    }
  }

  void _onSuccess() {
    Navigator.pushNamed(context, AppRoutes.otp,
        arguments: OtpPage(
            arguments: OtpScreenArguments(
          phone: phone!,
         
          caseEnum: OtpScreenCaseEnum.forgotPassword,
        )));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ForgetPasswordCubit, Async<void>>(
      listener: (context, state) {
        if (state.isSuccess) {
          _onSuccess();
        } else if (state.isFailure) {
          AppToasts.error(context, message: state.errorMessage ?? '');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: Dimensions.pageMargins,
            physics: const ClampingScrollPhysics(),
            child: Column(
              children: [
                AuthenticationHeaderWidget(
                  header: Text(appLocalizer.forgetPassword),
                  subHeader: appLocalizer.forgetPasswordDescription,
                ),
                const SizedBox(height: 24),
               
                  PhoneField(
                    initialValue: phone,
                    onChange: (phoneNumber) {
                      setState(() {
                        phone = phoneNumber;
                      });
                    },
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.33),
                  BlocBuilder<ForgetPasswordCubit, Async<void>>(
                    builder: (context, state) {
                      return AppButton(
                        text: appLocalizer.send,
                        isLoading: state.isLoading,
                        onPressed: _onSend,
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
