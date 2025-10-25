import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_fail_widget.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/inputs/app_text_form_field.dart';
import 'package:balacona/material/inputs/validator_field.dart';
import 'package:balacona/material/media/app_image.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/rating_bar/app_rating_bar.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';
import 'package:balacona/src/common/presentation/card_container/card_container.dart';
import 'package:balacona/src/orders/domain/entities/order_details_entity.dart';
import 'package:balacona/src/orders/presentation/order_details/products/rate_order/rate_products_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RateProductsPage extends StatefulWidget {
  final ProductOrderDetailsModel model;
  const RateProductsPage({
    super.key,
    required this.model,
  });

  @override
  State<RateProductsPage> createState() => _RateProductsPageState();
}

class _RateProductsPageState extends State<RateProductsPage> {
  late ProductOrderDetailsModel entity;
  List<RateProductsCubit> allCubits = [];
  @override
  void initState() {
    entity = widget.model;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appLocalizer.rateProducts),
      ),
      body: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, t) {
          if (!didPop) {
            bool isLoading = false;
            for (final cubit in allCubits) {
              if (cubit.state.isLoading) {
                isLoading = true;
                break;
              }
            }
            if (isLoading) {
              return;
            }
            AppRouter.pop(data: entity);
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              const SizedBox(
                height: 20,
              ),
              Text(
                appLocalizer.rateYourProducts,
                style: TextStyles.regular16.copyWith(
                  color: AppColors.text2,
                ),
              ),
              ...List.generate(
                entity.products.length,
                (index) => BlocProvider(
                  create: (context) {
                    final cubit = RateProductsCubit(entity.products[index]);
                    allCubits.add(cubit);
                    return cubit;
                  },
                  child: BlocConsumer<RateProductsCubit, Async>(
                    listener: (context, state) {
                      if (state.isSuccess) {
                        setState(() {
                          entity = entity.copyWith(
                            products: entity.products.map((e) {
                              if (e.id == entity.products[index].id) {
                                return entity.products[index].copyWith(
                                  isRated: true,
                                );
                              }
                              return e;
                            }).toList(),
                          );
                        });
                      }
                    },
                    builder: (context, state) {
                      return _RateProductCard(
                        model: entity.products[index],
                      );
                    },
                  ),
                ),
              ),
              if (checkIfAllRated == false)
                AppButton(
                  text: appLocalizer.send,
                  onPressed: () {
                    for (final cubit in allCubits) {
                      cubit.sendRate();
                    }
                  },
                ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool get checkIfAllRated {
    for (final product in entity.products) {
      if (product.isRated == false) {
        return false;
      }
    }
    return true;
  }
}

class _RateProductCard extends StatelessWidget {
  const _RateProductCard({required this.model});
  final CartItemForOrder model;

  @override
  Widget build(BuildContext context) {
    return CardContainer(
      child: Form(
        key: context.read<RateProductsCubit>().formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 10,
              children: [
                AppImage.rounded(
                  radius: 4,
                  path: model.mainImage,
                  width: 40,
                  height: 40,
                ),
                Expanded(
                  child: Text(
                    model.name,
                    style: TextStyles.regular14.copyWith(
                      color: AppColors.text2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                if (model.isRated == false &&
                    context.read<RateProductsCubit>().state.isInitial)
                  ValidatorField<int>(
                    validator: (value) =>
                        value != 0 ? null : appLocalizer.fieldRequired,
                    value: context.read<RateProductsCubit>().rate,
                    onSaved: (newValue) {
                      context.read<RateProductsCubit>().setRate(newValue!);
                    },
                    build: (context, hasError, errorMessage, value, onChange,
                            onSave, validate) =>
                        Column(
                      children: [
                        AppRatingBar(
                          itemSize: 20,
                          emptyIconColor: AppColors.warning500,
                          filledIconColor: AppColors.warning500,
                          useEmptyOutlineIcon: false,
                          onRatingUpdate: (e) {
                            context
                                .read<RateProductsCubit>()
                                .setRate(e.toInt());
                            onChange(e.toInt());
                            onSave();
                          },
                        ),
                        if (errorMessage?.isNotEmpty == true)
                          Padding(
                            padding: const EdgeInsets.only(top: 12.0),
                            child: Text(
                              errorMessage ?? '',
                              style: Theme.of(context)
                                  .inputDecorationTheme
                                  .errorStyle,
                            ),
                          )
                      ],
                    ),
                  ),
              ],
            ),
            if (model.isRated == false &&
                context.read<RateProductsCubit>().state.isInitial)
              Text(
                appLocalizer.addComment,
                style: TextStyles.regular14,
              ),
            if (model.isRated == false &&
                context.read<RateProductsCubit>().state.isInitial)
              AppTextFormField(
                controller: context.read<RateProductsCubit>().controller,
                hintText: appLocalizer.addComment,
                validate: (text) => Validator(text).defaultValidator,
                showCounter: true,
                maxLength: 200,
                maxLines: 4,
                minLines: 4,
              ),
            SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 12,
                children: [
                  if (context.read<RateProductsCubit>().state.isFailure)
                    AppFailWidget(
                      onRetry: () =>
                          context.read<RateProductsCubit>().sendRate(),
                    ),
                  if (model.isRated == false &&
                      context.read<RateProductsCubit>().state.isLoading == true)
                    const SpinKitLoadingWidget(),
                  if (model.isRated &&
                      context.read<RateProductsCubit>().state.isLoading ==
                          false)
                    AppSvgIcon(
                      path: AppIcons.successIc,
                      size: 60,
                    ),
                  if (model.isRated &&
                      context.read<RateProductsCubit>().state.isLoading ==
                          false)
                    Text(
                      appLocalizer.rateSuccess,
                      style: TextStyles.regular14,
                    ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
