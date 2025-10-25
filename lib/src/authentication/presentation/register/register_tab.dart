import 'package:balacona/src/notifications/helpers/firebase/firebase_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/intel_phone/phone_field.dart';
import 'package:balacona/material/inputs/name_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/domain/use_case/register_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';
import 'package:balacona/src/authentication/presentation/otp/otp_page.dart';
import 'package:balacona/src/authentication/presentation/register/register_cubit.dart';
import 'package:balacona/src/authentication/presentation/widgets/accept_terms_tile.dart';

class RegisterTab extends StatefulWidget {
  const RegisterTab({super.key});

  @override
  State<RegisterTab> createState() => _RegisterTabState();
}

class _RegisterTabState extends State<RegisterTab> {
  final nameController = TextEditingController();

  IntelPhoneNumberEntity? phone;

  final formKey = GlobalKey<FormState>();
  bool isTermsAndConditionsAccepted = false;

  void onTermsAndConditionsChanged(bool? value) {
    setState(() {
      isTermsAndConditionsAccepted = value ?? false;
    });
  }

  void onSubmit(BuildContext ctx) async {
    if (formKey.currentState?.validate() ?? false) {
      if (phone == null) {
        AppToasts.hint(ctx, message: appLocalizer.phoneFieldHint);
        return;
      }
      final token =
          await FirebaseHelper.getDeviceFcmToken() ?? "12345678912345678912";
      final params = RegisterParams(
        username: nameController.text,
        phone: phone!.getPhoneEntity.phone,
        countryCode: phone!.getPhoneEntity.code,
        deviceToken: token,
      );
      if (ctx.mounted) {
        BlocProvider.of<RegisterCubit>(ctx).register(params);
      }
    }
  }

  void onRegisterSuccess() async {
    await Navigator.pushNamed(
      context,
      AppRoutes.otp,
      arguments: OtpPage(
        arguments: OtpScreenArguments(
          caseEnum: OtpScreenCaseEnum.register,
          phone: phone!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) async {
          if (state.isSuccess) {
            onRegisterSuccess();
          } else if (state.isFailure) {
            AppToasts.error(context, message: state.errorMessage ?? '');
          }
        },
        builder: (context, state) => Padding(
          padding: Dimensions.pageMargins.copyWith(top: 0, bottom: 0),
          child: Form(
            key: formKey,
            child: Column(children: [
              const SizedBox(
                height: 36,
              ),
              NameField(
                controller: nameController,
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
              const SizedBox(height: 12),
              AcceptTermsAndConditionsWidget(
                isAccepted: isTermsAndConditionsAccepted,
                onChanged: onTermsAndConditionsChanged,
              ),
              const SizedBox(height: 32),
              AppButton(
                text: appLocalizer.next,
                isLoading: state.isLoading,
                onPressed: () => onSubmit(context),
              ),
              const SizedBox(
                height: 12,
              ),
              TextButton(
                child: Text(
                  appLocalizer.skipLogin,
                  style: TextStyles.semiBold16.copyWith(color: AppColors.text),
                ),
                onPressed: () {
                  AppAuthenticationBloc.of(context).add(GuestEvent());
                },
              )
            ]),
          ),
        ),
      ),
    );
  }
}
