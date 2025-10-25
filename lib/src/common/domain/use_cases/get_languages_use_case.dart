import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/language_entity.dart';
import 'package:balacona/src/common/domain/repository/common_repository.dart';

@injectable
class GetLanguagesUseCase extends IUseCase<List<LanguageEntity>, NoParams> {
  final CommonRepository _repository;

  GetLanguagesUseCase(this._repository);
  @override
  Future<Either<Failure, List<LanguageEntity>>> call(NoParams params) async {
    return await _repository.getLanguages();
  }
}
