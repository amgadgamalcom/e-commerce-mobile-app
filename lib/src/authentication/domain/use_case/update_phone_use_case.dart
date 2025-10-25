import 'package:balacona/src/authentication/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/authentication/domain/repository/authentication_repository.dart';

@Injectable()
class UpdatePhoneUseCase extends IUseCase<void, UpdatePhoneParams> {
  final AuthenticationRepository _repository;

  UpdatePhoneUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(UpdatePhoneParams params) async =>
      await _repository.updatePhone(params);
}

class UpdatePhoneParams {
  final PhoneEntity phoneEntity;
  UpdatePhoneParams({required this.phoneEntity});
  Map<String, dynamic> get toMap => {
        "country_code": phoneEntity.code,
        "mobile": phoneEntity.phone,
      };
}
