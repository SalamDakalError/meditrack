import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class SendOtpUseCase {
  final AuthRepository repository;
  SendOtpUseCase(this.repository);
  Future<Either<Failure, Unit>> call(String phoneNumber) => repository.sendOtp(phoneNumber);
}

@lazySingleton
class VerifyOtpUseCase {
  final AuthRepository repository;
  VerifyOtpUseCase(this.repository);
  Future<Either<Failure, AppUser>> call(String verificationId, String smsCode) => 
      repository.verifyOtp(verificationId, smsCode);
}
