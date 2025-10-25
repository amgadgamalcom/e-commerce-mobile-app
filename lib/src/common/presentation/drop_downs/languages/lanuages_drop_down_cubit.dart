import 'package:balacona/core/core.dart';
import 'package:balacona/core/di/di.dart';
import 'package:balacona/src/common/domain/entity/language_entity.dart';
import 'package:balacona/src/common/domain/use_cases/get_languages_use_case.dart';
import 'package:balacona/src/common/presentation/drop_downs/drop_down_cubit.dart';

class LanguagesDropDownCubit extends DropDownCubit<LanguageEntity> {
  LanguagesDropDownCubit();

  final GetLanguagesUseCase _getLanguagesUseCase = injector();

  @override
  void fetch() async {
    if (state.isSuccess) return;
    emit(const Async.loading());
    final result = await _getLanguagesUseCase(NoParams());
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
