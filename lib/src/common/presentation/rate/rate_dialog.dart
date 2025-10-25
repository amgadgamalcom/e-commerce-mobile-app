import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/app_text_form_field.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/material/rating_bar/app_rating_bar.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/src/common/domain/use_cases/send_rate_use_case.dart';
import 'package:balacona/src/common/presentation/rate/rate_dialog_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RateDialog extends StatefulWidget {
  final int? id;
  final RateParamsEnum type;
  const RateDialog({
    super.key,
    this.id,
    this.type = RateParamsEnum.app,
  });
  static Future<bool?> show(BuildContext context,
          {int? id, RateParamsEnum? type}) async =>
      await showAppDialog<bool?>(
        context: context,
        child: BlocProvider(
          create: (context) => RateDialogCubit(),
          child: RateDialog(
            id: id,
            type: type ?? RateParamsEnum.app,
          ),
        ),
      );

  @override
  State<RateDialog> createState() => _RateDialogState();
}

class _RateDialogState extends State<RateDialog> {
  final _formkey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  int _rating = 0;
  bool _showError = false;
  bool isDone = false;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formkey,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, t) {
          if (!didPop && !context.read<RateDialogCubit>().state.isLoading) {
            AppRouter.pop(data: isDone);
          }
        },
        child: BlocConsumer<RateDialogCubit, Async>(
          listener: (context, state) {
            if (state.isSuccess) {
              setState(() {
                isDone = true;
              });
            }
          },
          builder: (context, state) {
            if (state.isLoading) {
              return const Padding(
                padding: EdgeInsets.only(
                  top: 20,
                ),
                child: SpinKitLoadingWidget(),
              );
            } else if (state.isSuccess) {
              return Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: IconButton(
                      onPressed: () => AppRouter.pop(data: true),
                      icon: const Icon(Icons.close),
                    ),
                  ),
                  AppSvgIcon(
                    path: AppIcons.successIc,
                  ),
                  const SizedBox(
                    height: 32,
                  ),
                  Text(
                    appLocalizer.yourMessageSendSuccessMessage,
                    style: TextStyles.medium16,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              );
            } else if (state.isFailure) {
              return Padding(
                padding: const EdgeInsets.only(
                  top: 20,
                ),
                child: AppFailWidget(
                  onRetry: () {
                    onSave();
                  },
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.id != null
                          ? appLocalizer.rate
                          : appLocalizer.rateApp,
                      style: TextStyles.semiBold16,
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                AppRatingBar(
                  initialRating: _rating.toDouble(),
                  filledIconColor: AppColors.warning500,
                  onRatingUpdate: (e) {
                    setState(() {
                      _showError = false;
                      _rating = e.toInt();
                    });
                  },
                ),
                if (_showError)
                  Text(
                    appLocalizer.fieldRequired,
                    style: TextStyles.regular11.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                const SizedBox(
                  height: 16,
                ),
                AppTextFormField(
                  controller: _controller,
                  label: appLocalizer.addComment,
                  hintText: appLocalizer.writeYourComment,
                  maxLines: 4,
                  minLines: 4,
                  maxLength: 200,
                  validate: (text) =>
                      text?.isEmpty == true ? appLocalizer.fieldRequired : null,
                  showCounter: true,
                ),
                AppButton(
                  text: appLocalizer.send,
                  onPressed: onSave,
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void onSave() {
    if (_rating == 0) {
      setState(() {
        _showError = true;
      });
    }
    if (_formkey.currentState?.validate() == true) {
      if (_rating == 0) {
        return;
      }

      context.read<RateDialogCubit>().sendRate(
            RateParams(
              type: widget.type,
              id: widget.id,
              rate: _rating,
              review: _controller.text,
            ),
          );
    }
  }
}
