import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/follow_up_reminder.dart';
import '../../domain/entities/home_visit.dart';
import '../../domain/entities/referral.dart';
import '../../domain/entities/maternal_record.dart';
import '../../domain/entities/child_growth_record.dart';
import '../../domain/usecases/tracking_usecases.dart';

part 'specialized_tracking_event.dart';
part 'specialized_tracking_state.dart';

@injectable
class SpecializedTrackingBloc extends Bloc<SpecializedTrackingEvent, SpecializedTrackingState> {
  final GetFollowUpReminders getFollowUpReminders;
  final GetPatientReminders getPatientReminders;
  final AddFollowUpReminder addFollowUpReminder;
  final CompleteFollowUpReminder completeFollowUpReminder;
  final GetPatientReferrals getPatientReferrals;
  final AddReferral addReferral;
  final UpdateReferralStatus learnUpdateReferralStatus;
  final GetHomeVisits getHomeVisits;
  final GetPatientHomeVisits getPatientHomeVisits;
  final AddHomeVisit addHomeVisit;
  final GetMaternalRecords getMaternalRecords;
  final AddMaternalRecord addMaternalRecord;
  final UpdateMaternalStatus updateMaternalStatus;
  final GetChildGrowthRecords getChildGrowthRecords;
  final AddChildGrowthRecord addChildGrowthRecord;

  StreamSubscription<Either<Failure, List<FollowUpReminder>>>? _remindersSubscription;
  StreamSubscription<Either<Failure, List<Referral>>>? _referralsSubscription;
  StreamSubscription<Either<Failure, List<HomeVisit>>>? _visitsSubscription;
  StreamSubscription<Either<Failure, List<MaternalRecord>>>? _maternalSubscription;
  StreamSubscription<Either<Failure, List<ChildGrowthRecord>>>? _childGrowthSubscription;

  SpecializedTrackingBloc({
    required this.getFollowUpReminders,
    required this.getPatientReminders,
    required this.addFollowUpReminder,
    required this.completeFollowUpReminder,
    required this.getPatientReferrals,
    required this.addReferral,
    required this.learnUpdateReferralStatus,
    required this.getHomeVisits,
    required this.getPatientHomeVisits,
    required this.addHomeVisit,
    required this.getMaternalRecords,
    required this.addMaternalRecord,
    required this.updateMaternalStatus,
    required this.getChildGrowthRecords,
    required this.addChildGrowthRecord,
  }) : super(SpecializedTrackingInitial()) {
    on<LoadWorklistEvent>(_onLoadWorklist);
    on<AddFollowUpEvent>(_onAddFollowUp);
    on<CompleteFollowUpEvent>(_onCompleteFollowUp);
    on<LoadPatientReferralsEvent>(_onLoadPatientReferrals);
    on<LoadPatientTrackingDataEvent>(_onLoadPatientTrackingData);
    on<AddReferralEvent>(_onAddReferral);
    on<UpdateReferralStatusEvent>(_onUpdateReferralStatus);
    on<LoadHomeVisitsEvent>(_onLoadHomeVisits);
    on<AddHomeVisitEvent>(_onAddHomeVisit);
    on<LoadMaternalRecordsEvent>(_onLoadMaternalRecords);
    on<AddMaternalRecordEvent>(_onAddMaternalRecord);
    on<UpdateMaternalStatusEvent>(_onUpdateMaternalStatus);
    on<LoadChildGrowthRecordsEvent>(_onLoadChildGrowthRecords);
    on<AddChildGrowthRecordEvent>(_onAddChildGrowthRecord);
  }

  Future<void> _onLoadPatientTrackingData(
    LoadPatientTrackingDataEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    await _remindersSubscription?.cancel();
    await _referralsSubscription?.cancel();
    await _visitsSubscription?.cancel();
    await _maternalSubscription?.cancel();
    await _childGrowthSubscription?.cancel();
    
    if (state is! SpecializedTrackingLoaded) {
      emit(const SpecializedTrackingLoaded());
    }

    _remindersSubscription = getPatientReminders(event.patientId).listen((Either<Failure, List<FollowUpReminder>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<FollowUpReminder> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(reminders: data));
          }
        },
      );
    });

    _referralsSubscription = getPatientReferrals(event.patientId).listen((Either<Failure, List<Referral>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<Referral> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(patientReferrals: data));
          }
        },
      );
    });

    _visitsSubscription = getPatientHomeVisits(event.patientId).listen((Either<Failure, List<HomeVisit>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<HomeVisit> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(homeVisits: data));
          }
        },
      );
    });

    _maternalSubscription = getMaternalRecords(event.patientId).listen((Either<Failure, List<MaternalRecord>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<MaternalRecord> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(maternalRecords: data));
          }
        },
      );
    });

    _childGrowthSubscription = getChildGrowthRecords(event.patientId).listen((Either<Failure, List<ChildGrowthRecord>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<ChildGrowthRecord> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(childGrowthRecords: data));
          }
        },
      );
    });
  }

  Future<void> _onLoadWorklist(
    LoadWorklistEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    emit(SpecializedTrackingLoading());
    await _remindersSubscription?.cancel();
    
    emit(const SpecializedTrackingLoaded());

    _remindersSubscription = getFollowUpReminders(event.barangay).listen((Either<Failure, List<FollowUpReminder>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<FollowUpReminder> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(reminders: data));
          }
        },
      );
    });
  }

  Future<void> _onAddFollowUp(
    AddFollowUpEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await addFollowUpReminder(event.reminder);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Follow-up reminder added')),
    );
  }

  Future<void> _onCompleteFollowUp(
    CompleteFollowUpEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await completeFollowUpReminder(event.reminderId);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Reminder marked as completed')),
    );
  }

  Future<void> _onLoadPatientReferrals(
    LoadPatientReferralsEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    await _referralsSubscription?.cancel();
    if (state is! SpecializedTrackingLoaded) {
      emit(const SpecializedTrackingLoaded());
    }

    _referralsSubscription = getPatientReferrals(event.patientId).listen((Either<Failure, List<Referral>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<Referral> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(patientReferrals: data));
          }
        },
      );
    });
  }

  Future<void> _onAddReferral(
    AddReferralEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await addReferral(event.referral);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Referral added successfully')),
    );
  }

  Future<void> _onUpdateReferralStatus(
    UpdateReferralStatusEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await learnUpdateReferralStatus(event.referralId, event.status, event.outcome);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Referral updated')),
    );
  }

  Future<void> _onLoadHomeVisits(
    LoadHomeVisitsEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    await _visitsSubscription?.cancel();
    if (state is! SpecializedTrackingLoaded) {
      emit(const SpecializedTrackingLoaded());
    }

    _visitsSubscription = getHomeVisits(event.barangay, category: event.category).listen((Either<Failure, List<HomeVisit>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<HomeVisit> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(homeVisits: data));
          }
        },
      );
    });
  }

  Future<void> _onAddHomeVisit(
    AddHomeVisitEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await addHomeVisit(event.visit);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Home visit record saved')),
    );
  }

  Future<void> _onLoadMaternalRecords(
    LoadMaternalRecordsEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    await _maternalSubscription?.cancel();
    if (state is! SpecializedTrackingLoaded) {
      emit(const SpecializedTrackingLoaded());
    }

    _maternalSubscription = getMaternalRecords(event.patientId).listen((Either<Failure, List<MaternalRecord>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<MaternalRecord> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(maternalRecords: data));
          }
        },
      );
    });
  }

  Future<void> _onAddMaternalRecord(
    AddMaternalRecordEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await addMaternalRecord(event.record);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Maternal record added')),
    );
  }

  Future<void> _onUpdateMaternalStatus(
    UpdateMaternalStatusEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await updateMaternalStatus(event.recordId, event.status);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Maternal status updated')),
    );
  }

  Future<void> _onLoadChildGrowthRecords(
    LoadChildGrowthRecordsEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    await _childGrowthSubscription?.cancel();
    if (state is! SpecializedTrackingLoaded) {
      emit(const SpecializedTrackingLoaded());
    }

    _childGrowthSubscription = getChildGrowthRecords(event.patientId).listen((Either<Failure, List<ChildGrowthRecord>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<ChildGrowthRecord> data) {
          if (state is SpecializedTrackingLoaded) {
            emit((state as SpecializedTrackingLoaded).copyWith(childGrowthRecords: data));
          }
        },
      );
    });
  }

  Future<void> _onAddChildGrowthRecord(
    AddChildGrowthRecordEvent event,
    Emitter<SpecializedTrackingState> emit,
  ) async {
    final Either<Failure, Unit> result = await addChildGrowthRecord(event.record);
    result.fold(
      (Failure failure) => emit(SpecializedTrackingError(failure.message)),
      (Unit _) => emit(const SpecializedTrackingActionSuccess('Child growth record added')),
    );
  }

  @override
  Future<void> close() {
    _remindersSubscription?.cancel();
    _referralsSubscription?.cancel();
    _visitsSubscription?.cancel();
    _maternalSubscription?.cancel();
    _childGrowthSubscription?.cancel();
    return super.close();
  }
}
