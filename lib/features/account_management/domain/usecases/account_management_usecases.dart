import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../entities/staff_member.dart';
import '../repositories/account_management_repository.dart';

@lazySingleton
class CreateStaffAccountUseCase {
  final AccountManagementRepository repository;
  CreateStaffAccountUseCase(this.repository);

  Future<Either<Failure, Unit>> call({
    required String email,
    required String displayName,
    required UserRole role,
    required String barangayId,
  }) {
    return repository.createStaffAccount(
      email: email,
      displayName: displayName,
      role: role,
      barangayId: barangayId,
    );
  }
}

@lazySingleton
class DisableStaffAccountUseCase {
  final AccountManagementRepository repository;
  DisableStaffAccountUseCase(this.repository);

  Future<Either<Failure, Unit>> call(String uid) {
    return repository.disableStaffAccount(uid);
  }
}

@lazySingleton
class EnableStaffAccountUseCase {
  final AccountManagementRepository repository;
  EnableStaffAccountUseCase(this.repository);

  Future<Either<Failure, Unit>> call(String uid) {
    return repository.enableStaffAccount(uid);
  }
}

@lazySingleton
class ResetStaffPasswordUseCase {
  final AccountManagementRepository repository;
  ResetStaffPasswordUseCase(this.repository);

  Future<Either<Failure, Unit>> call(String email) {
    return repository.resetStaffPassword(email);
  }
}

@lazySingleton
class GetStaffMembersUseCase {
  final AccountManagementRepository repository;
  GetStaffMembersUseCase(this.repository);

  Stream<Either<Failure, List<StaffMember>>> call(String barangayId) {
    return repository.getStaffMembers(barangayId);
  }
}
