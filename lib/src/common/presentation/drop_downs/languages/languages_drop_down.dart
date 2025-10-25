import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/language_entity.dart';
import 'package:balacona/src/common/presentation/drop_downs/drop_down.dart';
import 'package:balacona/src/common/presentation/drop_downs/languages/lanuages_drop_down_cubit.dart';

class LanguagesDropDown extends StatelessWidget {
  const LanguagesDropDown({
    super.key,
    this.language = const [],
    this.onChanged,
  });
  final List<LanguageEntity> language;
  final void Function(List<LanguageEntity> value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return AppMultiDropDown<LanguageEntity>(
      value: language,
      itemDisplay: (displayValue) => displayValue?.name,
      onChanged: onChanged,
      title: appLocalizer.language,
      hint: appLocalizer.selectLanguages,
      cubit: LanguagesDropDownCubit(),
      // prefixIc: AppIcons.countryIc,
    );
  }
}
