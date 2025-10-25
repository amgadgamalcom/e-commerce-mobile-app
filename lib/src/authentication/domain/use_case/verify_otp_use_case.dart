import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/material/inputs/intel_phone/phone_field.dart';
import 'package:balacona/src/authentication/domain/repository/authentication_repository.dart';

@Injectable()
class VerifyOtpUseCase extends IUseCase<Unit, VerifyOtpParams> {
  final AuthenticationRepository _repository;

  VerifyOtpUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> call(VerifyOtpParams params) async {
    return await _repository.verifyOtp(params);
  }
}

class VerifyOtpParams {
  final String verificationCode;

  const VerifyOtpParams({
    required this.verificationCode,
  });

  Map<String, dynamic> get toMap => {
        "code": verificationCode,
      };
}

enum OtpScreenCaseEnum {
  register,
  updatePhone,
  forgotPassword,
  login,
}

class OtpScreenArguments {
  final IntelPhoneNumberEntity phone;
  final OtpScreenCaseEnum caseEnum;

  OtpScreenArguments({
    required this.phone,
    required this.caseEnum,
  });
}
