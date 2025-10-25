import 'package:balacona/core/core.dart';
import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  const CardContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.grey2Color,
        ),
      ),
      child: child,
    );
  }
}
