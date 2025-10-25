import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_loading_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/name_field.dart';
import 'package:balacona/material/toast/app_toast.dart';
import 'package:balacona/src/more/edit_profile/edit_name/edit_name_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditNamePage extends StatefulWidget {
  static const String routeName = '/edit-name';
  const EditNamePage({super.key});

  @override
  State<EditNamePage> createState() => _EditNamePageState();
}

class _EditNamePageState extends State<EditNamePage> {
  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    if (context.read<AppAuthenticationBloc>().state is AuthAuthenticatedState) {
      final state =
          context.read<AppAuthenticationBloc>().state as AuthAuthenticatedState;
      nameController.text = state.user.name;
    }
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          appLocalizer.changePersonalInfo,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocProvider(
          create: (context) => EditNameCubit(),
          child: BlocConsumer<EditNameCubit, Async>(
            listener: (context, state) {
              if (state.isLoading) {
                AppLoadingWidget.overlay();
              } else if (state.isSuccess) {
                AppLoadingWidget.removeOverlay();
                AppAuthenticationBloc.of(context).add(AuthRestartEvent());
                AppToasts.success(
                  context,
                  message: appLocalizer.usernameChangedSuccessMessage,
                );
                AppRouter.pop();
              } else if (state.isFailure) {
                AppLoadingWidget.removeOverlay();
                AppToasts.error(context, message: state.errorMessage ?? '');
              }
            },
            builder: (ctx, state) => Column(
              children: [
                NameField(
                  controller: nameController,
                  label: appLocalizer.username,
                ),
                AppButton(
                  text: appLocalizer.save,
                  onPressed: () =>
                      ctx.read<EditNameCubit>().updateName(nameController.text),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
