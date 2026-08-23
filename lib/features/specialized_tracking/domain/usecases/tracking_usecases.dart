import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../entities/follow_up_reminder.dart';
import '../entities/home_visit.dart';
import '../entities/referral.dart';
import '../entities/maternal_record.dart';
import '../entities/child_growth_record.dart';
import '../repositories/specialized_tracking_repository.dart';

@lazySingleton
class GetFollowUpReminders {
  final SpecializedTrackingRepository repository;
  GetFollowUpReminders(this.repository);
  Stream<Either<Failure, List<FollowUpReminder>>> call(String barangay) => repository.getFollowUpReminders(barangay);
}

@lazySingleton
class GetPatientReminders {
  final SpecializedTrackingRepository repository;
  GetPatientReminders(this.repository);
  Stream<Either<Failure, List<FollowUpReminder>>> call(String patientId) => repository.getPatientReminders(patientId);
}

@lazySingleton
class AddFollowUpReminder {
  final SpecializedTrackingRepository repository;
  AddFollowUpReminder(this.repository);
  Future<Either<Failure, Unit>> call(FollowUpReminder reminder) => repository.addFollowUpReminder(reminder);
}

@lazySingleton
class CompleteFollowUpReminder {
  final SpecializedTrackingRepository repository;
  CompleteFollowUpReminder(this.repository);
  Future<Either<Failure, Unit>> call(String reminderId) => repository.completeFollowUpReminder(reminderId);
}

@lazySingleton
class GetPatientReferrals {
  final SpecializedTrackingRepository repository;
  GetPatientReferrals(this.repository);
  Stream<Either<Failure, List<Referral>>> call(String patientId) => repository.getPatientReferrals(patientId);
}

@lazySingleton
class AddReferral {
  final SpecializedTrackingRepository repository;
  AddReferral(this.repository);
  Future<Either<Failure, Unit>> call(Referral referral) => repository.addReferral(referral);
}

@lazySingleton
class UpdateReferralStatus {
  final SpecializedTrackingRepository repository;
  UpdateReferralStatus(this.repository);
  Future<Either<Failure, Unit>> call(String referralId, ReferralStatus status, String? outcome) => 
      repository.updateReferralStatus(referralId, status, outcome);
}

@lazySingleton
class GetHomeVisits {
  final SpecializedTrackingRepository repository;
  GetHomeVisits(this.repository);
  Stream<Either<Failure, List<HomeVisit>>> call(String barangay, {PatientCategory? category}) => 
      repository.getHomeVisits(barangay, category: category);
}

@lazySingleton
class GetPatientHomeVisits {
  final SpecializedTrackingRepository repository;
  GetPatientHomeVisits(this.repository);
  Stream<Either<Failure, List<HomeVisit>>> call(String patientId) => 
      repository.getPatientHomeVisits(patientId);
}

@lazySingleton
class AddHomeVisit {
  final SpecializedTrackingRepository repository;
  AddHomeVisit(this.repository);
  Future<Either<Failure, Unit>> call(HomeVisit visit) => repository.addHomeVisit(visit);
}

@lazySingleton
class GetMaternalRecords {
  final SpecializedTrackingRepository repository;
  GetMaternalRecords(this.repository);
  Stream<Either<Failure, List<MaternalRecord>>> call(String patientId) => repository.getMaternalRecords(patientId);
}

@lazySingleton
class AddMaternalRecord {
  final SpecializedTrackingRepository repository;
  AddMaternalRecord(this.repository);
  Future<Either<Failure, Unit>> call(MaternalRecord record) => repository.addMaternalRecord(record);
}

@lazySingleton
class UpdateMaternalStatus {
  final SpecializedTrackingRepository repository;
  UpdateMaternalStatus(this.repository);
  Future<Either<Failure, Unit>> call(String recordId, PregnancyStatus status) => repository.updateMaternalStatus(recordId, status);
}

@lazySingleton
class GetChildGrowthRecords {
  final SpecializedTrackingRepository repository;
  GetChildGrowthRecords(this.repository);
  Stream<Either<Failure, List<ChildGrowthRecord>>> call(String patientId) => repository.getChildGrowthRecords(patientId);
}

@lazySingleton
class AddChildGrowthRecord {
  final SpecializedTrackingRepository repository;
  AddChildGrowthRecord(this.repository);
  Future<Either<Failure, Unit>> call(ChildGrowthRecord record) => repository.addChildGrowthRecord(record);
}
