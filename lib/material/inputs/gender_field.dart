import 'package:flutter/material.dart';
import 'package:balacona/core/config/theme/app_theme.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/app_radio_tile.dart';
import 'package:balacona/material/inputs/validator_field.dart';
import 'package:balacona/src/common/domain/entity/gender_enum.dart';

class GenderField extends StatelessWidget {
  const GenderField(
      {super.key, this.selectedGender, this.onChanged, this.validator});

  final GenderEnum? selectedGender;
  final void Function(GenderEnum? value)? onChanged;
  final String? Function(GenderEnum? value)? validator;

  @override
  Widget build(BuildContext context) {
    return ValidatorField<GenderEnum?>(
      onSaved: onChanged,
      validator:
          validator ?? (value) => Validator(value?.apiValue).defaultValidator,
      value: selectedGender,
      build:
          (context, hasError, errorMessage, value, onChange, onSave, validate) {
        return AnimatedSize(
            duration: Durations.medium3,
            alignment: AlignmentDirectional.centerStart,
            child: AnimatedContainer(
              duration: Durations.medium1,
              padding: hasError
                  ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
                  : EdgeInsets.zero,
              decoration: BoxDecoration(
                color: hasError ? AppColors.red50 : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appLocalizer.gender,
                        style:
                            Theme.of(context).inputDecorationTheme.labelStyle,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        spacing: 8,
                        children: GenderEnum.values.map(
                          (gender) {
                            final bool isSelected = gender == selectedGender;
                            return Expanded(
                                // flex: gender == GenderEnum.other ? 3 : 2,
                                child: InkWell(
                              onTap: () {
                                onChange(gender);
                                onSave();
                                validate();
                              },
                              borderRadius: BorderRadius.circular(32),
                              child: _Tile(
                                gender: gender,
                                isSelected: isSelected,
                              ),
                            ));
                          },
                        ).toList(),
                      ),
                    ],
                  ),
                  if (errorMessage?.isNotEmpty == true)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Text(
                        errorMessage ?? '',
                        style:
                            Theme.of(context).inputDecorationTheme.errorStyle,
                      ),
                    ),
                ],
              ),
            ));
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.gender,
    required this.isSelected,
  });
  final GenderEnum gender;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Durations.medium4,
      constraints: const BoxConstraints(minHeight: 40),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(
          color:
              isSelected ? AppColors.borderColor : AppColors.disableBorderColor,
        ),
        borderRadius: BorderRadius.circular(32),
        color: isSelected
            ? getThemeColor(
                darkColor: AppColors.primary.withAlpha(65),
                lightColor: AppColors.primary50,
              )
            : AppColors.canvasBackgroundColor,
      ),
      child: Row(
        spacing: 4,
        children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                gender.title,
                style: TextStyles.regular12.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.hintColor,
                ),
              ),
            ),
          ),
          AppRadioWidget(
            isSelected: isSelected,
          )
        ],
      ),
    );
  }
}
