import 'package:balacona/core/core.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';

class AppStyledRadioButton extends StatefulWidget {
  bool initialValue;
  void Function(bool isSelected) onChanged;
  final String title;
  AppStyledRadioButton({
    super.key,
    required this.title,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<AppStyledRadioButton> createState() => _AppStyledRadioButtonState();
}

class _AppStyledRadioButtonState extends State<AppStyledRadioButton> {
  @override
  Widget build(BuildContext context) {
    return Bounce(
      onTap: () => setState(() {
        widget.initialValue = true;
        widget.onChanged(widget.initialValue);
      }),
      child: AnimatedContainer(
        padding: const EdgeInsetsDirectional.only(
          end: 6,
        ),
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          border: Border.all(
            color:
                widget.initialValue ? AppColors.primary : AppColors.borderColor,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Radio(
              value: widget.initialValue,
              groupValue: true,
              onChanged: (e) => setState(
                () {
                  widget.initialValue = true;
                  widget.onChanged(widget.initialValue);
                },
              ),
            ),
            Flexible(child: Text(widget.title)),
          ],
        ),
      ),
    );
  }
}
