import 'package:balacona/src/authentication/domain/use_case/update_phone_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:balacona/core/core.dart';
import 'package:balacona/src/authentication/data/models/api_authentication_response.dart';
import 'package:balacona/src/authentication/domain/repository/authentication_repository.dart';
import 'package:balacona/src/authentication/domain/use_case/can_update_email_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/can_update_phone_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/forgot_password_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/register_use_case.dart';

import 'package:balacona/src/authentication/domain/use_case/resend_otp_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/reset_password_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';

import '../../domain/use_case/complete_register_use_case.dart';
import '../../domain/use_case/login_use_case.dart';

@Injectable(as: AuthenticationRepository)
class AuthenticationRepositoryImp implements AuthenticationRepository {
  final DioHelper _apiHelper;
  final SecureStorageRepository _secureStorageRepository;

  const AuthenticationRepositoryImp(
    this._apiHelper,
    this._secureStorageRepository,
  );

  ///

  @override
  DomainServiceType<Unit> login(LoginParams params) async {
    return await failureCollect(
      () async {
        // await Future.delayed(const Duration(seconds: 2));
        // return const Right(unit);
        final result = await _apiHelper.post(
          url: "auth/login",
          body: params.toMap,
        );
        final data = ApiLoggedUserResponse.fromJson(result['data']);
        await _secureStorageRepository.setToken(data.getAsValidTokenEntity);
        return const Right(unit);
      },
    );
  }

  @override
  DomainServiceType<Unit> register(RegisterParams params) async {
    return await failureCollect(
      () async {
        final result =
            await _apiHelper.post(url: "auth/register", body: params.toMap);
        final data = ApiLoggedUserResponse.fromJson(result['data']);
        await _secureStorageRepository.setToken(data.getAsValidTokenEntity);
        return const Right(unit);
      },
    );
  }

  @override
  DomainServiceType<Unit> completeRegister(
      CompleteRegisterParams params) async {
    return await failureCollect(
      () async {
        final tempHelper = _apiHelper.copyWith(
          (options) => options
            ..connectTimeout = const Duration(minutes: 5)
            ..sendTimeout = const Duration(minutes: 5)
            ..receiveTimeout = const Duration(minutes: 5),
        );
        await tempHelper.post(url: "complete-profile", body: params.toMap);
        await _secureStorageRepository.deleteAllCache();
        return const Right(unit);
      },
    );
  }

  /// Common Services
  ///

  @override
  DomainServiceType<void> forgotPassword(ForgotPasswordParams params) async {
    return await failureCollect<void>(() async {
      final result = await _apiHelper.post(
        url: "auth/forget-password",
        body: params.toMap,
      );
      final tokenValue = result["data"]["access_token"];
      final token = TokenModel.forSingleSession(token: tokenValue);
      await _secureStorageRepository.setToken(token);
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> resetPassword(ResetPasswordParams params) async {
    return await failureCollect<void>(() async {
      await _apiHelper.post(url: "auth/reset-password", body: params.toMap);
      await _secureStorageRepository.deleteAllCache();
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> updateName(String params) async {
    return await failureCollect<void>(() async {
      final result = await _apiHelper.post(
        url: "auth/update-profile",
        body: {"name": params},
      );
      final data = ApiLoggedUserResponse.fromJson(result['data']);
      await _secureStorageRepository.setCachedUser(data.user!.mapToCacheEntity);
      return const Right(null);
    });
  }

  @override
  DomainServiceType<Unit> verifyOtp(VerifyOtpParams params) async {
    return await failureCollect<Unit>(() async {
      final result = await _apiHelper.post(
        url: "auth/verify-otp",
        body: params.toMap,
      );
      final token = await _secureStorageRepository.getToken();
      result["data"]["access_token"] = token?.token;
      final data = ApiLoggedUserResponse.fromJson(result['data']);
      // final user = data.user;
      // if (user?.isVerified == false) {
      //   await _secureStorageRepository.setToken(data.getTokenForSingleSession);
      //   // await resendOtp(ResendOtpParams(phone: params?.phone));
      // } else if (user?.isCompleteProfile == false) {
      //   await _secureStorageRepository.setToken(data.getTokenForSingleSession);
      // } else {
      //   await _secureStorageRepository
      //       .setCachedUser(data.user.mapToCacheEntity);
      //   await _secureStorageRepository.setToken(data.getAsValidTokenEntity);
      // }
      await _secureStorageRepository.setCachedUser(data.user!.mapToCacheEntity);

      return const Right(unit);
      // switch (params.verifyCase) {
      //   case OtpScreenCaseEnum.register:
      //     await _apiHelper.post(url: "auth/verify-otp", body: params.toMap);
      //     final token = await _secureStorageRepository.getToken();
      //     if (token != null) {
      //       await _secureStorageRepository
      //           .setToken(TokenEntity.get(token.token));
      //     }

      //     break;
      //   case OtpScreenCaseEnum.updatePhone:
      //     await _apiHelper.post(
      //         url: "auth/verify-mobile-otp", body: params.toMap);
      //     await _secureStorageRepository.deleteAllCache();
      //   case OtpScreenCaseEnum.forgotPassword:
      //     await _apiHelper.post(url: "auth/verify-otp", body: params.toMap);
      //     break;
      //   case OtpScreenCaseEnum.login:
      //     await _apiHelper.post(url: "auth/verify-otp", body: params.toMap);

      //     await _secureStorageRepository.deleteAllCache();

      //     break;
      // }
      // return const Right(null);
    });
  }

  @override
  DomainServiceType<void> resendOtp(ResendOtpParams params) async {
    return await failureCollect<void>(() async {
      await _apiHelper.post(url: "auth/resend-otp", body: params.toMap);
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> logOut() async {
    return await failureCollect<void>(
      () async {
        await _apiHelper.post(url: "auth/logout");
        await _secureStorageRepository.deleteAllCache();
        return const Right(null);
      },
    );
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    return await failureCollect<void>(() async {
      await _apiHelper.delete(url: "auth/delete-account");
      await _secureStorageRepository.deleteAllCache();
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> canUpdateEmail(CanUpdateEmailParams params) async {
    return await failureCollect<void>(() async {
      await _apiHelper.post(
        url: "auth/change-email",
        body: params.toMap,
      );
      return const Right(null);
    });
  }

  @override
  DomainServiceType<void> canUpdateMobile(CanUpdatePhoneParams params) async {
    return await failureCollect<void>(() async {
      await _apiHelper.post(
        url: "auth/change-mobile",
        body: params.toMap,
      );
      return const Right(null);
    });
  }

  @override
  DomainServiceType<Unit> updatePhone(UpdatePhoneParams params) async {
    return await failureCollect<Unit>(() async {
      final result = await _apiHelper.post(
        url: "auth/change-mobile",
        body: params.toMap,
      );
      final data = ApiLoggedUserResponse.fromJson(result['data']);
      await _secureStorageRepository.setToken(data.getAsValidTokenEntity);
      await _secureStorageRepository.setCachedUser(data.user!.mapToCacheEntity);
      return const Right(unit);
    });
  }
}
