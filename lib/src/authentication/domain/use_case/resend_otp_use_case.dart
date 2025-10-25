import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/authentication/domain/entities/user_entity.dart';
import 'package:balacona/src/authentication/domain/repository/authentication_repository.dart';

@Injectable()
class ResendOtpUseCase extends IUseCase<void, ResendOtpParams> {
  final AuthenticationRepository _repository;

  ResendOtpUseCase(this._repository);

  @override
  Future<Either<Failure, void>> call(ResendOtpParams params) async {
    return await _repository.resendOtp(params);
  }
}

class ResendOtpParams extends NoParams {
  final PhoneEntity phone;

  ResendOtpParams({
    required this.phone,
  });

  @override
  Map<String, dynamic> get toMap => phone.toMap;
}
