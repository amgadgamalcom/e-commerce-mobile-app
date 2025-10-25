import 'package:balacona/core/core.dart';
import 'package:balacona/material/buttons/app_button.dart';
import 'package:balacona/material/overlay/show_dialog.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_events_params.dart';
import 'package:balacona/src/orders/domain/entities/get_all_orders_products_params.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class AllOrdersProductsFilterDialog extends StatefulWidget {
  final GetAllOrdersProductsParams? params;
  const AllOrdersProductsFilterDialog({
    super.key,
    this.params,
  });
  @override
  State<AllOrdersProductsFilterDialog> createState() =>
      _AllOrdersProductsFilterDialogState();
  static Future<GetAllOrdersProductsParams?> show(BuildContext ctx,
          {GetAllOrdersProductsParams? params}) async =>
      await showAppDialog<GetAllOrdersProductsParams?>(
        context: ctx,
        child: AllOrdersProductsFilterDialog(
          params: params,
        ),
      );
}

class _AllOrdersProductsFilterDialogState
    extends State<AllOrdersProductsFilterDialog> {
  GetAllOrdersProductsParams? params;
  @override
  void initState() {
    params = widget.params;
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
        Column(
          spacing: 12,
          children: [
            ...AllOrdersStatusTypes.productFilters.map(
              (e) => e.toWidget(
                params?.type == e,
                onClick: (e) {
                  setState(() {
                    params = params?.copyWith(
                      type: e,
                    );
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 32,
        ),
        AppButton(
          text: appLocalizer.search_,
          onPressed: () => AppRouter.pop(
            data: params,
          ),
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
