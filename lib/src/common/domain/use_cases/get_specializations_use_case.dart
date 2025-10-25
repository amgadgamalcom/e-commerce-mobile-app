import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/specialization_entity.dart';
import 'package:balacona/src/common/domain/repository/common_repository.dart';

@injectable
class GetSpecializationsUseCase
    extends IUseCase<List<SpecializationEntity>, NoParams> {
  final CommonRepository _repository;

  GetSpecializationsUseCase(this._repository);
  @override
  Future<Either<Failure, List<SpecializationEntity>>> call(
      NoParams params) async {
    return await _repository.getSpecializations();
  }
}
