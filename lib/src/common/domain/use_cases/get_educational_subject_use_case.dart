import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/educational_subject_entity.dart';
import 'package:balacona/src/common/domain/repository/common_repository.dart';

@injectable
class GetEducationalSubjectUseCase
    extends IUseCase<List<EducationalSubjectEntity>, NoParams> {
  final CommonRepository _repository;

  GetEducationalSubjectUseCase(this._repository);
  @override
  Future<Either<Failure, List<EducationalSubjectEntity>>> call(
      NoParams params) async {
    return await _repository.getEducationalSubject();
  }
}
