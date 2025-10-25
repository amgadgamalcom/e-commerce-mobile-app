import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:balacona/core/core.dart';
import 'app_text_form_field.dart';

class NameField extends StatelessWidget {
  final void Function(String name)? onChanged;
  final void Function(String name)? onFieldSubmitted;
  final TextEditingController? controller;
  final String? Function(String? text)? validator;
  final String? label;
  final String? hint;
  final TextStyle? labelStyle;
  final TextStyle? style;
  final Color? fillColor;
  final bool showPrefixIcon;
  final Widget? prefix;
  final bool isFloatingLabel;
  final bool isOptional;
  final bool readOnly;
  final Widget? suffixIcon;
  final String? prefixIcon;

  const NameField({
    super.key,
    this.onChanged,
    this.onFieldSubmitted,
    this.controller,
    this.validator,
    this.label,
    this.hint,
    this.labelStyle,
    this.style,
    this.fillColor,
    this.showPrefixIcon = true,
    this.prefix,
    this.isFloatingLabel = false,
    this.isOptional = false,
    this.readOnly = false,
    this.suffixIcon,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      controller: controller,
      maxLength: 100,
      readOnly: readOnly,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      labelTextStyle: labelStyle,
      validate:
          validator ?? (name) => Validator(name).name(isOptional: isOptional),
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      label: label ?? appLocalizer.name,
      hintText: hint ?? appLocalizer.enterName,
      inputType: TextInputType.name,
      inputTextStyle: style,
      fillColor: fillColor,
      inputFormatters: [
        FilteringTextInputFormatter.singleLineFormatter,
        CapitalizeFirstInputFormatter(),
        FilteringTextInputFormatter.deny("*"),
        FilteringTextInputFormatter.deny("\t\t"),
        FilteringTextInputFormatter.deny("-"),
        FilteringTextInputFormatter.deny("/"),
        FilteringTextInputFormatter.deny("?"),
        FilteringTextInputFormatter.deny("&"),
        FilteringTextInputFormatter.deny("%"),
        FilteringTextInputFormatter.deny("\$"),
        FilteringTextInputFormatter.deny("@"),
        FilteringTextInputFormatter.deny("!"),
        FilteringTextInputFormatter.deny("+"),
        FilteringTextInputFormatter.deny("|"),
        FilteringTextInputFormatter.deny("<"),
        FilteringTextInputFormatter.deny(">"),
        FilteringTextInputFormatter.deny("{"),
        FilteringTextInputFormatter.deny("}"),
        FilteringTextInputFormatter.deny("["),
        FilteringTextInputFormatter.deny("]"),
        FilteringTextInputFormatter.deny("."),
        FilteringTextInputFormatter.deny("~"),
        FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
      ],
      // prefixIcon: (isFocused) =>
      //     AppSvgIcon(path: prefixIcon ?? AppIcons.userIc),
    );
  }
}
