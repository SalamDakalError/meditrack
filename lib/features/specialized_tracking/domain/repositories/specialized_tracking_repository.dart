import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/follow_up_reminder.dart';
import '../entities/home_visit.dart';
import '../entities/referral.dart';
import '../entities/maternal_record.dart';
import '../entities/child_growth_record.dart';

abstract class SpecializedTrackingRepository {
  Stream<Either<Failure, List<FollowUpReminder>>> getFollowUpReminders(String barangay);
  Stream<Either<Failure, List<FollowUpReminder>>> getPatientReminders(String patientId);
  Future<Either<Failure, Unit>> addFollowUpReminder(FollowUpReminder reminder);
  Future<Either<Failure, Unit>> completeFollowUpReminder(String reminderId);
  
  Stream<Either<Failure, List<Referral>>> getPatientReferrals(String patientId);
  Future<Either<Failure, Unit>> addReferral(Referral referral);
  Future<Either<Failure, Unit>> updateReferralStatus(String referralId, ReferralStatus status, String? outcome);

  Stream<Either<Failure, List<HomeVisit>>> getHomeVisits(String barangay, {PatientCategory? category});
  Stream<Either<Failure, List<HomeVisit>>> getPatientHomeVisits(String patientId);
  Future<Either<Failure, Unit>> addHomeVisit(HomeVisit visit);

  // Maternal Health
  Stream<Either<Failure, List<MaternalRecord>>> getMaternalRecords(String patientId);
  Future<Either<Failure, Unit>> addMaternalRecord(MaternalRecord record);
  Future<Either<Failure, Unit>> updateMaternalStatus(String recordId, PregnancyStatus status);

  // Child Growth
  Stream<Either<Failure, List<ChildGrowthRecord>>> getChildGrowthRecords(String patientId);
  Future<Either<Failure, Unit>> addChildGrowthRecord(ChildGrowthRecord record);
}
