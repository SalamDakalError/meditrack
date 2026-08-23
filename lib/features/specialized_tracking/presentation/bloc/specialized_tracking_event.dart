part of 'specialized_tracking_bloc.dart';

abstract class SpecializedTrackingEvent extends Equatable {
  const SpecializedTrackingEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoadWorklistEvent extends SpecializedTrackingEvent {
  final String barangay;
  const LoadWorklistEvent(this.barangay);

  @override
  List<Object?> get props => <Object?>[barangay];
}

class AddFollowUpEvent extends SpecializedTrackingEvent {
  final FollowUpReminder reminder;
  const AddFollowUpEvent(this.reminder);

  @override
  List<Object?> get props => <Object?>[reminder];
}

class CompleteFollowUpEvent extends SpecializedTrackingEvent {
  final String reminderId;
  const CompleteFollowUpEvent(this.reminderId);

  @override
  List<Object?> get props => <Object?>[reminderId];
}

class LoadPatientReferralsEvent extends SpecializedTrackingEvent {
  final String patientId;
  const LoadPatientReferralsEvent(this.patientId);

  @override
  List<Object?> get props => <Object?>[patientId];
}

class LoadPatientTrackingDataEvent extends SpecializedTrackingEvent {
  final String patientId;
  const LoadPatientTrackingDataEvent(this.patientId);

  @override
  List<Object?> get props => <Object?>[patientId];
}

class AddReferralEvent extends SpecializedTrackingEvent {
  final Referral referral;
  const AddReferralEvent(this.referral);

  @override
  List<Object?> get props => <Object?>[referral];
}

class UpdateReferralStatusEvent extends SpecializedTrackingEvent {
  final String referralId;
  final ReferralStatus status;
  final String? outcome;

  const UpdateReferralStatusEvent(this.referralId, this.status, this.outcome);

  @override
  List<Object?> get props => <Object?>[referralId, status, outcome];
}

class LoadHomeVisitsEvent extends SpecializedTrackingEvent {
  final String barangay;
  final PatientCategory? category;
  const LoadHomeVisitsEvent(this.barangay, {this.category});

  @override
  List<Object?> get props => <Object?>[barangay, category];
}

class AddHomeVisitEvent extends SpecializedTrackingEvent {
  final HomeVisit visit;
  const AddHomeVisitEvent(this.visit);

  @override
  List<Object?> get props => <Object?>[visit];
}

class LoadMaternalRecordsEvent extends SpecializedTrackingEvent {
  final String patientId;
  const LoadMaternalRecordsEvent(this.patientId);

  @override
  List<Object?> get props => <Object?>[patientId];
}

class AddMaternalRecordEvent extends SpecializedTrackingEvent {
  final MaternalRecord record;
  const AddMaternalRecordEvent(this.record);

  @override
  List<Object?> get props => <Object?>[record];
}

class UpdateMaternalStatusEvent extends SpecializedTrackingEvent {
  final String recordId;
  final PregnancyStatus status;
  const UpdateMaternalStatusEvent(this.recordId, this.status);

  @override
  List<Object?> get props => <Object?>[recordId, status];
}

class LoadChildGrowthRecordsEvent extends SpecializedTrackingEvent {
  final String patientId;
  const LoadChildGrowthRecordsEvent(this.patientId);

  @override
  List<Object?> get props => <Object?>[patientId];
}

class AddChildGrowthRecordEvent extends SpecializedTrackingEvent {
  final ChildGrowthRecord record;
  const AddChildGrowthRecordEvent(this.record);

  @override
  List<Object?> get props => <Object?>[record];
}
