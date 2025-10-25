import 'package:balacona/src/authentication/domain/use_case/update_phone_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:balacona/core/core.dart';

import 'package:balacona/src/authentication/domain/use_case/can_update_email_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/can_update_phone_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/forgot_password_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/login_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/register_use_case.dart';

import 'package:balacona/src/authentication/domain/use_case/resend_otp_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/reset_password_use_case.dart';
import 'package:balacona/src/authentication/domain/use_case/verify_otp_use_case.dart';

import '../use_case/complete_register_use_case.dart';

abstract class AuthenticationRepository {
  DomainServiceType<Unit> login(LoginParams params);
  DomainServiceType<Unit> register(RegisterParams params);

  DomainServiceType<Unit> completeRegister(CompleteRegisterParams params);

  /// Common
  ///
  DomainServiceType<void> forgotPassword(ForgotPasswordParams params);
  DomainServiceType<void> resetPassword(ResetPasswordParams params);
  DomainServiceType<Unit> verifyOtp(VerifyOtpParams params);
  DomainServiceType<void> resendOtp(ResendOtpParams params);
  DomainServiceType<void> updateName(String params);
  DomainServiceType<void> canUpdateEmail(CanUpdateEmailParams params);
  DomainServiceType<void> canUpdateMobile(CanUpdatePhoneParams params);
  DomainServiceType<void> logOut();
  DomainServiceType<void> deleteAccount();

  DomainServiceType<Unit> updatePhone(UpdatePhoneParams params);
}
