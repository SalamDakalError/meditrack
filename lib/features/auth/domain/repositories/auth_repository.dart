import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/app_user.dart';

abstract class AuthRepository {
  Future<Either<Failure, AppUser>> login(String email, String password);
  Future<Either<Failure, AppUser>> register(String email, String password);
  Future<Either<Failure, Unit>> logout();
  Stream<AppUser?> get user;
  Future<Either<Failure, AppUser>> getCurrentUser();
  
  // Phone Auth
  Future<Either<Failure, Unit>> sendOtp(String phoneNumber);
  Future<Either<Failure, AppUser>> verifyOtp(String verificationId, String smsCode);
  
  // Patient Code Linking
  Future<Either<Failure, Unit>> linkPatientCode(String patientCode);
}
