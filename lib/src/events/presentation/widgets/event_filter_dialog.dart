import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/media/svg_icon.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/material/paginated_scroll_view/presentation/paginated_scroll_view_cubit.dart';
import 'package:balacona/material/widgets/riyal_price_text.dart';
import 'package:balacona/src/common/presentation/app_styled_radio_button/app_styled_radio_button.dart';
import 'package:balacona/src/events/domain/entities/get_events_params_entity.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class EventFilterDialog extends StatefulWidget {
  final GetEventsParams? params;
  final PaginatedCubit cubit;
  const EventFilterDialog({
    super.key,
    this.params,
    required this.cubit,
  });
  @override
  State<EventFilterDialog> createState() => _EventFilterDialogState();
  static Future<GetEventsParams?> show(BuildContext ctx,
          {GetEventsParams? params, required PaginatedCubit cubit}) async =>
      await showAppDialog<GetEventsParams?>(
        context: ctx,
        child: EventFilterDialog(
          cubit: cubit,
          params: params,
        ),
      );
}

class _EventFilterDialogState extends State<EventFilterDialog> {
  late bool isHighest;
  late bool nearest;
  late final double startRange;
  late final double endRange;
  SfRangeValues? rangeValues;

  @override
  void initState() {
    isHighest = (widget.params?.filterPrice == FilterwithPrice.highest ||
        widget.params?.filterPrice == null);
    nearest = widget.params?.location ?? false;
    startRange =
        double.parse(widget.cubit.fullJson?["data"]?["min_price"] ?? "0");
    endRange =
        double.parse(widget.cubit.fullJson?["data"]?["max_price"] ?? "100");

    rangeValues = SfRangeValues(
      widget.params?.rangeValues?.start ?? startRange,
      widget.params?.rangeValues?.end ?? endRange,
    );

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
          height: 40,
        ),
        if (widget.cubit.fullJson?["data"]?["min_price"] != null &&
            widget.cubit.fullJson?["data"]?["max_price"] != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                  min: startRange,
                  max: endRange,
                  enableTooltip: true,
                  values: rangeValues!,
                  inactiveColor: AppColors.primary50,
                  thumbShape: CustomThumbShape(
                    fillColor: AppColors.primary,
                    secondaryBorderColor: AppColors.primary50,
                  ),
                  stepSize: 1,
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
                    price: startRange.toString(),
                    priceTextStyle: TextStyles.semiBold14.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  RiyalPriceText(
                    price: endRange.toString(),
                    priceTextStyle: TextStyles.semiBold14.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 24,
              ),
            ],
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
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  backgroundColor:
                      WidgetStatePropertyAll(AppColors.primary100)),
              onPressed: () {
                AppRouter.pop(
                  data: const GetEventsParams(),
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
