part of '../all_products_page.dart';

class ProductFilterDialog extends StatefulWidget {
  final GetProductsParams? params;
  const ProductFilterDialog({super.key, this.params});
  @override
  State<ProductFilterDialog> createState() => _ProductFilterDialogState();
  static Future<GetProductsParams?> show(BuildContext ctx,
          {GetProductsParams? params}) async =>
      await showAppDialog<GetProductsParams?>(
        context: ctx,
        child: ProductFilterDialog(
          params: params,
        ),
      );
}

class _ProductFilterDialogState extends State<ProductFilterDialog> {
  late bool isHighest;
  SfRangeValues? rangeValues;

  @override
  void initState() {
    isHighest = (widget.params?.filterPrice == FilterwithPrice.highest ||
        widget.params?.filterPrice == null);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductFilterDataCubit()..getData(),
      child:
          BlocBuilder<ProductFilterDataCubit, Async<ProductFilterDataEntity>>(
        builder: (ctx, state) {
          if (state.isLoading) {
            return const Padding(
              padding: EdgeInsets.only(
                top: 20,
              ),
              child: SpinKitLoadingWidget(),
            );
          }
          if (state.isFailure) {
            return AppFailWidget(
              onRetry: () => ctx.read<ProductFilterDataCubit>().getData(),
            );
          }
          rangeValues ??= SfRangeValues(
            widget.params?.rangeValues?.start ??
                state.data!.priceRange.lowestPrice,
            widget.params?.rangeValues?.end ??
                state.data!.priceRange.highestPrice,
          );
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
              AppSingleDropDown<ProductCategory>(
                value: widget.params?.category,
                onChanged: (e) {
                  widget.params?.category = e;
                },
                items: state.data!.productCategories,
                itemDisplay: (e) => e?.name,
                title: appLocalizer.productCategory,
                hint: appLocalizer.selectCategory,
              ),
              Text(
                appLocalizer.price,
                style: TextStyles.medium14,
              ),
              const SizedBox(
                height: 9,
              ),
              SfRangeSliderTheme(
                data: SfRangeSliderThemeData(
                    tooltipTextStyle: TextStyles.regular12.copyWith(
                  color: Colors.white,
                )),
                child: SfRangeSlider(
                  min: state.data!.priceRange.lowestPrice,
                  max: state.data!.priceRange.highestPrice,
                  enableTooltip: true,
                  values: rangeValues!,
                  inactiveColor: AppColors.primary50,
                  thumbShape: CustomThumbShape(
                    fillColor: AppColors.primary,
                    secondaryBorderColor: AppColors.primary50,
                  ),
                  stepSize: 50,
                  onChanged: (SfRangeValues values) {
                    setState(() {
                      rangeValues = values;
                    });
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RiyalPriceText(
                    price: state.data!.priceRange.lowestPrice.toString(),
                    priceTextStyle: TextStyles.semiBold14.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  RiyalPriceText(
                    price: state.data!.priceRange.highestPrice.toString(),
                    priceTextStyle: TextStyles.semiBold14.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 24,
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
                      title: appLocalizer.offersOnly,
                      initialValue: !isHighest,
                      onChanged: (e) => setState(() {
                        isHighest = !e;
                      }),
                    ),
                  ),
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
                          rangeValues: rangeValues,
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
                        data: GetProductsParams(),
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
        },
      ),
    );
  }
}

class CustomThumbShape extends SfThumbShape {
  final Color fillColor;
  final Color primaryBorderColor;
  final Color secondaryBorderColor;
  final double primaryBorderWidth;
  final double secondaryBorderWidth;
  final double size;

  CustomThumbShape({
    this.fillColor = Colors.deepPurple,
    this.primaryBorderColor = Colors.white,
    this.secondaryBorderColor = Colors.black,
    this.primaryBorderWidth = 2.0,
    this.secondaryBorderWidth = 4.0,
    this.size = 20.0,
  });

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required RenderBox? child,
    dynamic currentValue,
    SfRangeValues? currentValues,
    required Animation<double> enableAnimation,
    required Paint? paint,
    required RenderBox parentBox,
    required TextDirection textDirection,
    required SfSliderThemeData themeData,
    required SfThumb? thumb,
  }) {
    final Canvas canvas = context.canvas;
    final double radius = size / 2;

    // Secondary border (outermost ring)
    final Paint secondaryPaint = Paint()
      ..color = secondaryBorderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = secondaryBorderWidth;

    canvas.drawCircle(center, radius + primaryBorderWidth / 2, secondaryPaint);

    // Primary border (middle ring)
    final Paint primaryPaint = Paint()
      ..color = primaryBorderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = primaryBorderWidth;

    canvas.drawCircle(center, radius, primaryPaint);

    // Fill (innermost circle)
    final Paint fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius - primaryBorderWidth / 2, fillPaint);
  }

  @override
  Size getPreferredSize(SfSliderThemeData themeData) {
    final totalRadius = size / 2 + primaryBorderWidth + secondaryBorderWidth;
    return Size(totalRadius * 2, totalRadius * 2);
  }
}

class CustomTooltipShape extends SfTooltipShape {
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final double padding;

  CustomTooltipShape({
    this.backgroundColor = Colors.black,
    this.textColor = Colors.white,
    this.borderRadius = 8.0,
    this.padding = 8.0,
  });

  @override
  void paint(
    PaintingContext context,
    Offset center,
    Offset thumbCenter,
    TextPainter textPainter, {
    required Animation<double> animation,
    required Paint paint,
    required RenderBox parentBox,
    required SfSliderThemeData sliderThemeData,
    required Rect trackRect,
  }) {
    final Canvas canvas = context.canvas;

    final double tooltipWidth = textPainter.width + 2 * padding;
    final double tooltipHeight = textPainter.height + 2 * padding;

    final Rect tooltipRect = Rect.fromCenter(
      center: Offset(thumbCenter.dx, thumbCenter.dy - 40),
      width: tooltipWidth,
      height: tooltipHeight,
    );

    final RRect rRect = RRect.fromRectAndRadius(
      tooltipRect,
      Radius.circular(borderRadius),
    );

    // Draw background
    final Paint fillPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;

    canvas.drawRRect(rRect, fillPaint);

    // Draw text
    final Offset textOffset = Offset(
      tooltipRect.left + padding,
      tooltipRect.top + padding,
    );

    // Override text color
    final TextPainter coloredText = TextPainter(
      text: TextSpan(
        text: (textPainter.text as TextSpan?)?.text ?? '',
        style: TextStyle(
          color: textColor,
          fontSize: textPainter.text?.style?.fontSize ?? 14,
          fontWeight: textPainter.text?.style?.fontWeight ?? FontWeight.normal,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    coloredText.paint(canvas, textOffset);
  }

  Size getPreferredSize(TextPainter textPainter, Offset thumbCenter,
      SfSliderThemeData themeData) {
    return Size(
        textPainter.width + 2 * padding, textPainter.height + 2 * padding);
  }
}
