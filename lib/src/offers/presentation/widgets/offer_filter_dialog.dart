import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/src/common/presentation/drop_downs/drop_down.dart';
import 'package:balacona/src/home/domain/entities/main_category_entity.dart';
import 'package:balacona/src/home/presentation/home_cubit.dart';
import 'package:balacona/src/offers/domain/entities/get_offer_params_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OfferFilterDialog extends StatefulWidget {
  final GetOffersParams? params;
  const OfferFilterDialog({super.key, this.params});
  @override
  State<OfferFilterDialog> createState() => _OfferFilterDialogState();
  static Future<GetOffersParams?> show(BuildContext ctx,
          {GetOffersParams? params}) async =>
      await showAppDialog<GetOffersParams?>(
        context: ctx,
        child: OfferFilterDialog(
          params: params,
        ),
      );
}

class _OfferFilterDialogState extends State<OfferFilterDialog> {
  late bool nearest;
  MainCategoryEntity? category;
  @override
  void initState() {
    nearest = widget.params?.location ?? false;
    if (widget.params?.categoryId != null) {
      category =
          context.read<HomeCubit>().state.mainCategories.data?.firstWhere(
                (element) => element.id == widget.params?.categoryId,
              );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(appLocalizer.search_),
            const Spacer(),
            IconButton(
              onPressed: () => AppRouter.pop(),
              icon: const Icon(
                Icons.close,
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 16,
        ),
        AppSingleDropDown<MainCategoryEntity>(
          value: category,
          items: context.read<HomeCubit>().state.mainCategories.data ?? [],
          onChanged: (value) {
            category = value;
          },
          itemDisplay: (item) => item?.label,
          title: appLocalizer.categories,
          hint: appLocalizer.selectCategory,
        ),
        // Text(
        //   appLocalizer.price,
        //   style: TextStyles.medium14,
        // ),
        // const SizedBox(
        //   height: 9,
        // ),
        // SfRangeSliderTheme(
        //   data: SfRangeSliderThemeData(
        //       tooltipTextStyle: TextStyles.regular12.copyWith(
        //     color: Colors.white,
        //   )),
        //   child: SfRangeSlider(
        //     min: startRange,
        //     max: endRange,
        //     enableTooltip: true,
        //     values: rangeValues!,
        //     inactiveColor: AppColors.primary50,
        //     thumbShape: CustomThumbShape(
        //       fillColor: AppColors.primary,
        //       secondaryBorderColor: AppColors.primary50,
        //     ),
        //     stepSize: 1,
        //     onChanged: (SfRangeValues values) {
        //       setState(() {
        //         rangeValues = values;
        //       });
        //     },
        //   ),
        // ),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     RiyalPriceText(
        //       price: startRange.toString(),
        //       priceTextStyle: TextStyles.semiBold14.copyWith(
        //         color: AppColors.primary,
        //       ),
        //     ),
        //     RiyalPriceText(
        //       price: endRange.toString(),
        //       priceTextStyle: TextStyles.semiBold14.copyWith(
        //         color: AppColors.primary,
        //       ),
        //     ),
        //   ],
        // ),
        // const SizedBox(
        //   height: 24,
        // ),
        // Row(
        //   children: [
        //     Expanded(
        //       child: AppStyledRadioButton(
        //         title: appLocalizer.highestRate,
        //         initialValue: isHighest,
        //         onChanged: (e) => setState(() {
        //           isHighest = e;
        //         }),
        //       ),
        //     ),
        //     const SizedBox(
        //       width: 12,
        //     ),
        //     Expanded(
        //       child: AppStyledRadioButton(
        //         title: appLocalizer.lowestRate,
        //         initialValue: !isHighest,
        //         onChanged: (e) => setState(() {
        //           isHighest = !e;
        //         }),
        //       ),
        //     ),
        //   ],
        // ),
        // const SizedBox(
        //   height: 20,
        // ),
        const SizedBox(
          height: 20,
        ),
        Row(
          children: [
            Checkbox(
              activeColor: AppColors.primary,
              value: nearest,
              onChanged: (e) => setState(
                () {
                  if (e != null) {
                    nearest = e;
                  }
                },
              ),
            ),
            Text(appLocalizer.nearest),
          ],
        ),
        const SizedBox(
          height: 32,
        ),
        Row(
          children: [
            Expanded(
              child: AppButton(
                text: appLocalizer.search_,
                onPressed: () => AppRouter.pop(
                  data: widget.params?.copyWith(
                    location: nearest,
                    categoryId: category?.id,
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            IconButton(
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 18,
              ),
              style: ButtonStyle(
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  backgroundColor:
                      WidgetStatePropertyAll(AppColors.primary100)),
              onPressed: () {
                AppRouter.pop(
                  data: const GetOffersParams(),
                );
              },
              icon: AppSvgIcon(
                path: AppIcons.refresh,
                size: 30,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
