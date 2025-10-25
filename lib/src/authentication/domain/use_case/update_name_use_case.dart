import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/authentication/domain/repository/authentication_repository.dart';

@Injectable()
class UpdateNameUseCase extends IUseCase<void, String> {
  final AuthenticationRepository _repository;

  UpdateNameUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(String params) async =>
      await _repository.updateName(params);
}
