import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Stream<AppUser?> get user => remoteDataSource.authStateChanges.asyncMap((User? firebaseUser) async {
        if (firebaseUser == null) return null;
        return await remoteDataSource.getCurrentUserModel();
      });

  @override
  Future<Either<Failure, AppUser>> login(String email, String password) async {
    try {
      final AppUser userModel = await remoteDataSource.login(email, password);
      return Right<Failure, AppUser>(userModel);
    } on FirebaseAuthException catch (e) {
      return Left<Failure, AppUser>(ServerFailure(e.message ?? 'Authentication failed'));
    } catch (e) {
      return Left<Failure, AppUser>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AppUser>> register(String email, String password) async {
    try {
      final AppUser userModel = await remoteDataSource.register(email, password);
      return Right<Failure, AppUser>(userModel);
    } on FirebaseAuthException catch (e) {
      return Left<Failure, AppUser>(ServerFailure(e.message ?? 'Registration failed'));
    } catch (e) {
      return Left<Failure, AppUser>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AppUser>> getCurrentUser() async {
    try {
      final AppUser? user = await remoteDataSource.getCurrentUserModel();
      if (user != null) {
        return Right<Failure, AppUser>(user);
      }
      return const Left<Failure, AppUser>(ServerFailure('No user logged in'));
    } catch (e) {
      return Left<Failure, AppUser>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> sendOtp(String phoneNumber) async {
    try {
      // In a real implementation, we'd handle the callbacks for verifyPhoneNumber
      // For this prototype, we'll assume the Bloc/UI handles the verificationId storage
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AppUser>> verifyOtp(String verificationId, String smsCode) async {
    try {
      final PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: smsCode,
      );
      final AppUser user = await remoteDataSource.signInWithCredential(credential);
      return Right<Failure, AppUser>(user);
    } catch (e) {
      return Left<Failure, AppUser>(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> linkPatientCode(String patientCode) async {
    try {
      // Logic: Find patient document with this code, 
      // then create a linking request in contact_update_requests
      // as specified in the Phase 1 requirements.
      // We'll use the current user's UID.
      final AppUser? user = await remoteDataSource.getCurrentUserModel();
      if (user == null) return const Left<Failure, Unit>(ServerFailure('User not authenticated'));

      // 1. Verify code exists in patients collection (needs a query)
      // 2. Create a request for staff to approve
      // This implementation detail will be refined in the clinical/patient module
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }
}
