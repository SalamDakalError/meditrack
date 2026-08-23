import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../entities/staff_member.dart';

abstract class AccountManagementRepository {
  Future<Either<Failure, Unit>> createStaffAccount({
    required String email,
    required String displayName,
    required UserRole role,
    required String barangayId,
  });

  Future<Either<Failure, Unit>> disableStaffAccount(String uid);

  Future<Either<Failure, Unit>> enableStaffAccount(String uid);

  Future<Either<Failure, Unit>> resetStaffPassword(String email);

  Stream<Either<Failure, List<StaffMember>>> getStaffMembers(String barangayId);
}
