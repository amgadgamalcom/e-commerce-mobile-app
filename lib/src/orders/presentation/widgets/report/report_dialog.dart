import 'dart:io';

import 'package:balacona/core/core.dart';
import 'package:balacona/core/utils/picker/media_picker_utils.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/app_text_form_field.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/orders/domain/use_cases/report_order_use_case.dart';
import 'package:balacona/src/orders/presentation/widgets/report/report_dialog_cubit.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ReportDialog extends StatefulWidget {
  final int id;
  const ReportDialog({
    super.key,
    required this.id,
  });
  static Future<void> show(
    BuildContext context, {
    required int id,
  }) async =>
      await showAppDialog(
        context: context,
        child: BlocProvider(
          create: (context) => ReportDialogCubit(),
          child: ReportDialog(
            id: id,
          ),
        ),
      );

  @override
  State<ReportDialog> createState() => _ReportDialogState();
}

class _ReportDialogState extends State<ReportDialog> {
  final _formkey = GlobalKey<FormState>();
  final _subjectController = TextEditingController();
  final _descriptionController = TextEditingController();
  AttachmentEntity? image;

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formkey,
      child: BlocBuilder<ReportDialogCubit, Async>(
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
                    onPressed: () => AppRouter.pop(),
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
                  appLocalizer.reportSubmitted,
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
                    appLocalizer.report,
                    style: TextStyles.semiBold16,
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(
                height: 16,
              ),
              AppTextFormField(
                controller: _subjectController,
                label: appLocalizer.reportSubject,
                hintText: appLocalizer.reportSubjectHint,
                validate: (text) =>
                    text?.isEmpty == true ? appLocalizer.fieldRequired : null,
              ),
              AppTextFormField(
                controller: _descriptionController,
                label: appLocalizer.reportDescription,
                hintText: appLocalizer.reportDescription,
                maxLines: 4,
                minLines: 4,
                validate: (text) =>
                    text?.isEmpty == true ? appLocalizer.fieldRequired : null,
              ),
              const SizedBox(
                height: 12,
              ),
              Text(
                appLocalizer.attachImage,
                style: TextStyles.medium14,
              ),
              const SizedBox(
                height: 8,
              ),
              Bounce(
                onTap: () async {
                  final result =
                      await MediaPickerUtils.pickImage(ImageSource.gallery);
                  if (result != null) {
                    setState(() {
                      image = result;
                    });
                  }
                },
                child: CardContainer(
                  padding: const EdgeInsets.all(11),
                  child: Column(
                    children: [
                      if (image != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.file(
                            File(image!.path),
                            fit: BoxFit.cover,
                            height: 32,
                            width: 32,
                          ),
                        ),
                      if (image == null)
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.borderColor,
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: AppSvgIcon(
                            path: AppIcons.attachImageIc,
                            size: 14,
                          ),
                        ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        image != null
                            ? "${image!.name}.${image!.extension}"
                            : appLocalizer.imagesExt,
                        style: TextStyles.regular12.copyWith(
                          color: AppColors.text4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 32,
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
    );
  }

  void onSave() {
    if (_formkey.currentState?.validate() == true) {
      context.read<ReportDialogCubit>().sendReport(
            ReportOrderUseCaseParams(
              orderId: widget.id,
              subject: _subjectController.text,
              description: _descriptionController.text,
              image: image,
            ),
          );
    }
  }
}
