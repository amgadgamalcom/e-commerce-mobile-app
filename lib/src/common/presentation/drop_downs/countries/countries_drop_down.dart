import 'package:flutter/material.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/country_entity.dart';
import 'package:balacona/src/common/presentation/drop_downs/countries/countries_drop_down_cubit.dart';
import 'package:balacona/src/common/presentation/drop_downs/drop_down.dart';

class CountriesDropDown extends StatelessWidget {
  const CountriesDropDown({
    super.key,
    this.country,
    this.onChanged,
  });
  final CountryEntity? country;
  final void Function(CountryEntity? value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return AppSingleDropDown(
      value: country,
      itemDisplay: (displayValue) => displayValue?.name,
      onChanged: onChanged,
      title: appLocalizer.country,
      hint: appLocalizer.selectCountry,
      cubit: CountriesDropDownCubit(),
      // prefixIc: AppIcons.countryIc,
    );
  }
}
