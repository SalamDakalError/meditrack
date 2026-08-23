part of 'specialized_tracking_bloc.dart';

abstract class SpecializedTrackingState extends Equatable {
  const SpecializedTrackingState();

  @override
  List<Object?> get props => <Object?>[];
}

class SpecializedTrackingInitial extends SpecializedTrackingState {}

class SpecializedTrackingLoading extends SpecializedTrackingState {}

class SpecializedTrackingLoaded extends SpecializedTrackingState {
  final List<FollowUpReminder> reminders;
  final List<Referral> patientReferrals;
  final List<HomeVisit> homeVisits;
  final List<MaternalRecord> maternalRecords;
  final List<ChildGrowthRecord> childGrowthRecords;

  const SpecializedTrackingLoaded({
    this.reminders = const <FollowUpReminder>[],
    this.patientReferrals = const <Referral>[],
    this.homeVisits = const <HomeVisit>[],
    this.maternalRecords = const <MaternalRecord>[],
    this.childGrowthRecords = const <ChildGrowthRecord>[],
  });

  @override
  List<Object?> get props => <Object?>[reminders, patientReferrals, homeVisits, maternalRecords, childGrowthRecords];

  SpecializedTrackingLoaded copyWith({
    List<FollowUpReminder>? reminders,
    List<Referral>? patientReferrals,
    List<HomeVisit>? homeVisits,
    List<MaternalRecord>? maternalRecords,
    List<ChildGrowthRecord>? childGrowthRecords,
  }) {
    return SpecializedTrackingLoaded(
      reminders: reminders ?? this.reminders,
      patientReferrals: patientReferrals ?? this.patientReferrals,
      homeVisits: homeVisits ?? this.homeVisits,
      maternalRecords: maternalRecords ?? this.maternalRecords,
      childGrowthRecords: childGrowthRecords ?? this.childGrowthRecords,
    );
  }
}

class SpecializedTrackingActionSuccess extends SpecializedTrackingState {
  final String message;
  const SpecializedTrackingActionSuccess(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}

class SpecializedTrackingError extends SpecializedTrackingState {
  final String message;
  const SpecializedTrackingError(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}
