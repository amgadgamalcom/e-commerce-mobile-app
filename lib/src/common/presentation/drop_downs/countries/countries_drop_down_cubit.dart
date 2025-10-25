import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/common/domain/entity/country_entity.dart';
import 'package:balacona/src/common/domain/use_cases/get_countries_use_case.dart';
import 'package:balacona/src/common/presentation/drop_downs/drop_down_cubit.dart';

class CountriesDropDownCubit extends DropDownCubit<CountryEntity> {
  CountriesDropDownCubit();

  final GetCountriesUseCase _getCountriesUseCase = injector();

  @override
  void fetch() async {
    if (state.isSuccess) return;
    emit(const Async.loading());
    final result = await _getCountriesUseCase(NoParams());
    result.fold(
      (failer) {
        emit(Async.failure(failer));
      },
      (data) {
        emit(Async.success(data));
      },
    );
  }
}
