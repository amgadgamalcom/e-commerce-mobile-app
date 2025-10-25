import 'package:balacona/src/notifications/helpers/firebase/firebase_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/intel_phone/phone_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/domain/use_case/login_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';
import 'package:balacona/src/authentication/presentation/otp/otp_page.dart';
import 'package:balacona/src/authentication/presentation/login/login_cubit.dart';

class LoginTab extends StatefulWidget {
  const LoginTab({super.key});

  @override
  State<LoginTab> createState() => _LoginTabState();
}

class _LoginTabState extends State<LoginTab> {
  IntelPhoneNumberEntity? phone;
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, Async>(
        listener: (context, state) {
          if (state.isFailure) {
            AppToasts.error(context, message: state.errorMessage ?? '');
            return;
          } else if (state.isSuccess) {
            onLoginSuccess();
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const SizedBox(
                    height: 36,
                  ),
                  PhoneField(
                    validator: (phoneNumber) {
                      if (phoneNumber?.countryISOCode == "SA" &&
                          phoneNumber?.number.startsWith("0") == true) {
                        return appLocalizer.invalidPhoneNumber;
                      }
                      return null;
                    },
                    initialValue: phone,
                    onChange: (phoneNumber) {
                      setState(() {
                        phone = phoneNumber;
                      });
                    },
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  AppButton(
                    text: appLocalizer.login,
                    isLoading: state.isLoading,
                    onPressed: () => onLoginPressed(context),
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  TextButton(
                    child: Text(
                      appLocalizer.skipLogin,
                      style:
                          TextStyles.semiBold16.copyWith(color: AppColors.text),
                    ),
                    onPressed: () {
                      AppAuthenticationBloc.of(context).add(GuestEvent());
                    },
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void onLoginPressed(BuildContext ctx) async {
    final isValidForm = formKey.currentState?.validate() ?? false;

    if (isValidForm) {
      if (phone == null) {
        AppToasts.hint(ctx, message: appLocalizer.phoneFieldHint);
        return;
      } else if (phone != null) {
        final token =
            await FirebaseHelper.getDeviceFcmToken() ?? "12345678912345678912";
        final params = LoginParams(
          phone: phone!.getPhoneEntity,
          countryCode: phone!.countryCode,
          deviceToken: token,
        );
        if (ctx.mounted) {
          ctx.read<LoginCubit>().logIn(params);
        }
      }
    }
  }

  void onLoginSuccess() {
    Navigator.of(context).pushNamed(
      AppRoutes.otp,
      arguments: OtpPage(
        arguments: OtpScreenArguments(
          phone: phone!,
          caseEnum: OtpScreenCaseEnum.login,
        ),
      ),
    );
    // else if (user.isCompleteProfile == false) {
    //   Navigator.of(context).pushNamed(AppRoutes.completeRegister);
    // } else {
    //   Navigator.of(context).popUntil((route) => route.isFirst);
    //   AppAuthenticationBloc.of(context).add(AuthenticatedEvent());
    // }
  }
}
