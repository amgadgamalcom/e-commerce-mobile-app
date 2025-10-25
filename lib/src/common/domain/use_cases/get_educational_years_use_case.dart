import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/educational_year_entity.dart';
import 'package:balacona/src/common/domain/repository/common_repository.dart';

@injectable
class GetEducationalYearsUseCase
    extends IUseCase<List<EducationalYearEntity>, int> {
  final CommonRepository _repository;

  GetEducationalYearsUseCase(this._repository);
  @override
  Future<Either<Failure, List<EducationalYearEntity>>> call(
      int params) async {
    return await _repository.getEducationalYears(params);
  }
}
