import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_loading_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/intel_phone/phone_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/domain/use_case/can_update_phone_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';
import 'package:balacona/src/authentication/presentation/otp/otp_page.dart';
import 'package:balacona/src/authentication/presentation/update_phone/update_phone_cubit.dart';

class StudentUpdatePhonePage extends StatefulWidget {
  const StudentUpdatePhonePage({super.key});

  @override
  State<StudentUpdatePhonePage> createState() => _StudentUpdatePhonePageState();
}

class _StudentUpdatePhonePageState extends State<StudentUpdatePhonePage> {
  IntelPhoneNumberEntity? phone;
  final formKey = GlobalKey<FormState>();

  void onSave() {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {
      final params = CanUpdatePhoneParams(
        phone: phone!.getPhoneEntity,
      );
      context.read<UpdatePhoneCubit>().canUpdate(params);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: BlocListener<UpdatePhoneCubit, Async<void>>(
          listener: (context, state) {
            if (state.isSuccess) {
              AppLoadingWidget.removeOverlay();
              Navigator.of(context).pushNamed(AppRoutes.studentOtp,
                  arguments: OtpPage(
                      arguments: OtpScreenArguments(
                    phone: phone!,
                    caseEnum: OtpScreenCaseEnum.updatePhone,
                  )));
            } else if (state.isFailure) {
              AppLoadingWidget.removeOverlay();
              AppToasts.error(context, message: state.errorMessage ?? '');
            } else if (state.isLoading) {
              AppLoadingWidget.overlay();
            }
          },
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.backgroundColor,
              title: Text(appLocalizer.changePhoneNumber),
            ),
            body: Column(
              children: [
                PhoneField(
                  validator: (phoneNumber) {
                    if (phoneNumber?.countryISOCode == "SA" &&
                        phoneNumber?.number.startsWith("0") == true) {
                      return appLocalizer.invalidPhoneNumber;
                    }
                    return null;
                  },
                  initialValue: phone,
                  onChange: (value) {
                    phone = value;
                  },
                ),
                SizedBox(height: MediaQuery.of(context).size.height * .5),
                AppButton(
                  text: appLocalizer.save,
                  onPressed: onSave,
                ),
                const SizedBox(height: 32),
              ],
            ),
          )),
    );
  }
}
