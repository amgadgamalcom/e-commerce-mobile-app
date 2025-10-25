import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/common/domain/entity/country_entity.dart';
import 'package:balacona/src/common/domain/repository/common_repository.dart';

@injectable
class GetCountriesUseCase extends IUseCase<List<CountryEntity>, NoParams> {
  final CommonRepository _repository;

  GetCountriesUseCase(this._repository);
  @override
  Future<Either<Failure, List<CountryEntity>>> call(NoParams params) async {
    return await _repository.getCountries();
  }
}
