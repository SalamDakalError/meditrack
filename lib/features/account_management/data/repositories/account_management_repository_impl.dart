import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/staff_member.dart';
import '../../domain/repositories/account_management_repository.dart';
import '../models/staff_model.dart';

@LazySingleton(as: AccountManagementRepository)
class AccountManagementRepositoryImpl implements AccountManagementRepository {
  final FirebaseFirestore _firestore;
  final FirebaseFunctions _functions;

  AccountManagementRepositoryImpl(this._firestore, this._functions);

  @override
  Future<Either<Failure, Unit>> createStaffAccount({
    required String email,
    required String displayName,
    required UserRole role,
    required String barangayId,
  }) async {
    try {
      final HttpsCallable callable = _functions.httpsCallable('createStaffAccount');
      await callable.call<void>(<String, dynamic>{
        'email': email,
        'displayName': displayName,
        'role': role.name,
        'barangayId': barangayId,
      });
      return const Right<Failure, Unit>(unit);
    } on FirebaseFunctionsException catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.message ?? 'Failed to create account'));
    } catch (e) {
      return Left<Failure, Unit>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> disableStaffAccount(String uid) async {
    try {
      final HttpsCallable callable = _functions.httpsCallable('disableStaffAccount');
      await callable.call<void>(<String, dynamic>{'uid': uid});
      return const Right<Failure, Unit>(unit);
    } on FirebaseFunctionsException catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.message ?? 'Failed to disable account'));
    } catch (e) {
      return Left<Failure, Unit>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> enableStaffAccount(String uid) async {
    try {
      final HttpsCallable callable = _functions.httpsCallable('enableStaffAccount');
      await callable.call<void>(<String, dynamic>{'uid': uid});
      return const Right<Failure, Unit>(unit);
    } on FirebaseFunctionsException catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.message ?? 'Failed to enable account'));
    } catch (e) {
      return Left<Failure, Unit>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> resetStaffPassword(String email) async {
    try {
      final HttpsCallable callable = _functions.httpsCallable('resetStaffPassword');
      await callable.call<void>(<String, dynamic>{'email': email});
      return const Right<Failure, Unit>(unit);
    } on FirebaseFunctionsException catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.message ?? 'Failed to reset password'));
    } catch (e) {
      return Left<Failure, Unit>(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<StaffMember>>> getStaffMembers(String barangayId) {
    return _firestore
        .collection('staff')
        .where('barangayId', isEqualTo: barangayId)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<StaffMember> members = snapshot.docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => StaffModel.fromFirestore(doc))
            .toList();
        return Right<Failure, List<StaffMember>>(members);
      } catch (e) {
        return Left<Failure, List<StaffMember>>(ServerFailure(e.toString()));
      }
    });
  }
}
