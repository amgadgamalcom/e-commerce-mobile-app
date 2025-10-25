import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/src/common/presentation/app_styled_radio_button/app_styled_radio_button.dart';
import 'package:balacona/src/products/domain/entities/get_products_params.dart';
import 'package:balacona/src/providers/domain/use_cases/get_providers_use_case.dart';
import 'package:flutter/material.dart';

class ProviderFilterDialog extends StatefulWidget {
  final GetProvidersParams? params;
  const ProviderFilterDialog({super.key, this.params});
  @override
  State<ProviderFilterDialog> createState() => _ProviderFilterDialogState();
  static Future<GetProvidersParams?> show(BuildContext ctx,
          {GetProvidersParams? params}) async =>
      await showAppDialog<GetProvidersParams?>(
        context: ctx,
        child: ProviderFilterDialog(
          params: params,
        ),
      );
}

class _ProviderFilterDialogState extends State<ProviderFilterDialog> {
  late bool isHighest;
  late bool nearest;

  @override
  void initState() {
    isHighest = (widget.params?.filterPrice == FilterwithPrice.highest ||
        widget.params?.filterPrice == null);
    nearest = widget.params?.location ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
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
          height: 40,
        ),
        Row(
          children: [
            Expanded(
              child: AppStyledRadioButton(
                title: appLocalizer.highestRate,
                initialValue: isHighest,
                onChanged: (e) => setState(() {
                  isHighest = e;
                }),
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Expanded(
              child: AppStyledRadioButton(
                title: appLocalizer.lowestRate,
                initialValue: !isHighest,
                onChanged: (e) => setState(() {
                  isHighest = !e;
                }),
              ),
            ),
          ],
        ),
        if (!AppAuthenticationBloc.of(context).isGuest)
          const SizedBox(
            height: 20,
          ),
        if (!AppAuthenticationBloc.of(context).isGuest)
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
                    filterPrice: isHighest
                        ? FilterwithPrice.highest
                        : FilterwithPrice.lowest,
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
                  data: GetProvidersParams(
                    categoryId: widget.params?.categoryId ?? 0,
                  ),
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
