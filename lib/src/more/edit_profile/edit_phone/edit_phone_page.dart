import 'package:balacona/core/config/router/app_routes.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_loading_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/intel_phone/phone_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/authentication/domain/entities/user_entity.dart';
import 'package:balacona/src/authentication/domain/use_case/update_phone_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';
import 'package:balacona/src/authentication/presentation/otp/otp_page.dart';
import 'package:balacona/src/more/edit_profile/edit_phone/edit_phone_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditPhonePage extends StatefulWidget {
  static const String routeName = '/EditPhonePage';
  const EditPhonePage({super.key});

  @override
  State<EditPhonePage> createState() => _EditPhonePageState();
}

class _EditPhonePageState extends State<EditPhonePage> {
  PhoneEntity? newPhoneNumber;
  @override
  void initState() {
    if (context.read<AppAuthenticationBloc>().state is AuthAuthenticatedState) {
      final state =
          context.read<AppAuthenticationBloc>().state as AuthAuthenticatedState;
      newPhoneNumber = state.user.mobile;
    }
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.changePhoneNumber,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocProvider(
          create: (context) => EditPhoneCubit(),
          child: BlocConsumer<EditPhoneCubit, Async>(
            listener: (context, state) {
              if (state.isLoading) {
                AppLoadingWidget.overlay();
              } else if (state.isSuccess) {
                AppLoadingWidget.removeOverlay();
                onSuccess();
                // context.read<AppAuthenticationBloc>().add(AuthenticatedEvent());
                // AppToasts.success(
                //   context,
                //   message: appLocalizer.phoneNumberChangedSuccessMessage,
                // );
              } else if (state.isFailure) {
                AppLoadingWidget.removeOverlay();
                AppToasts.error(context, message: state.errorMessage ?? '');
              }
            },
            builder: (ctx, state) => Column(
              children: [
                PhoneField(
                  validator: (phoneNumber) {
                    if (phoneNumber?.countryISOCode == "SA" &&
                        phoneNumber?.number.startsWith("0") == true) {
                      return appLocalizer.invalidPhoneNumber;
                    }
                    return null;
                  },
                  initialValue: newPhoneNumber!.toIntelPhoneEntity(),
                  onChange: (newVal) => newPhoneNumber = newVal.getPhoneEntity,
                ),
                AppButton(
                  text: appLocalizer.save,
                  onPressed: () => onSave(ctx),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onSave(BuildContext ctx) {
    // AppAuthenticationBloc.of(context).add(LoggedOutEvent());
    ctx.read<EditPhoneCubit>().updatePhone(
          UpdatePhoneParams(
            phoneEntity: newPhoneNumber!,
          ),
        );
  }

  void onSuccess() async {
    AppAuthenticationBloc.of(context).add(UnAuthorizedEvent());
    await Navigator.pushNamed(
      context,
      AppRoutes.otp,
      arguments: OtpPage(
        arguments: OtpScreenArguments(
          caseEnum: OtpScreenCaseEnum.updatePhone,
          phone: newPhoneNumber!.toIntelPhoneEntity(),
        ),
      ),
    );
  }
}
