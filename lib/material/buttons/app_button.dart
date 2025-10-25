import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:balacona/material/spin_kit_loading_widget.dart';

class AppButton extends StatelessWidget {
  final Color? buttonColor;
  final String text;
  final TextStyle? textStyle;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final Widget? leading;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;
  final double? elevation;

  const AppButton({
    super.key,
    this.isLoading = false,
    this.isEnabled = true,
    this.buttonColor,
    required this.text,
    this.textStyle,
    this.elevation = 0,
    this.onPressed,
    this.isExpanded = true,
    this.leading,
    this.trailing,
    this.padding,
  });

  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = isEnabled == false;
    return Bounce(
      child: ElevatedButton(
        statesController:
            isDisabled ? WidgetStatesController({WidgetState.disabled}) : null,
        onPressed: isDisabled
            ? null
            : isLoading
                ? () {}
                : onPressed,
        clipBehavior: Clip.antiAlias,
        style: ElevatedButton.styleFrom(
          elevation: elevation,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: buttonColor,
          backgroundBuilder: buttonColor != null
              ? (context, states, child) {
                  return Container(
                    decoration: BoxDecoration(color: buttonColor),
                    child: child,
                  );
                }
              : null,
          padding: padding,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
          children: [
            if (leading != null) ...[
              const SizedBox(width: 6),
              leading!,
            ],
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  text,
                  style: textStyle,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                ),
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 6),
              (isLoading)
                  ? const SpinKitLoadingWidget(color: Colors.white)
                  : trailing!
            ] else ...[
              const SizedBox(width: 6),
              (isLoading)
                  ? const SpinKitLoadingWidget(
                      color: Colors.white,
                    )
                  : const SizedBox()
            ]
          ],
        ),
      ),
    );
  }
}
