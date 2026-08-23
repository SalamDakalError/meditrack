import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/follow_up_reminder.dart';
import '../../domain/entities/home_visit.dart';
import '../../domain/entities/referral.dart';
import '../../domain/entities/maternal_record.dart';
import '../../domain/entities/child_growth_record.dart';
import '../../domain/repositories/specialized_tracking_repository.dart';
import '../models/follow_up_reminder_model.dart';
import '../models/home_visit_model.dart';
import '../models/referral_model.dart';
import '../models/maternal_record_model.dart';
import '../models/child_growth_record_model.dart';

@LazySingleton(as: SpecializedTrackingRepository)
class SpecializedTrackingRepositoryImpl implements SpecializedTrackingRepository {
  final FirebaseFirestore firestore;

  SpecializedTrackingRepositoryImpl(this.firestore);

  @override
  Stream<Either<Failure, List<FollowUpReminder>>> getFollowUpReminders(String barangay) {
    return firestore
        .collection('follow_up_reminders')
        .where('barangay', isEqualTo: barangay)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<FollowUpReminderModel> reminders = snapshot.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => FollowUpReminderModel.fromFirestore(doc)).toList();
        return Right<Failure, List<FollowUpReminder>>(reminders);
      } catch (e) {
        return Left<Failure, List<FollowUpReminder>>(ServerFailure(e.toString()));
      }
    });
  }

  @override
  Stream<Either<Failure, List<FollowUpReminder>>> getPatientReminders(String patientId) {
    return firestore
        .collection('follow_up_reminders')
        .where('patientId', isEqualTo: patientId)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<FollowUpReminderModel> reminders = snapshot.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => FollowUpReminderModel.fromFirestore(doc)).toList();
        return Right<Failure, List<FollowUpReminder>>(reminders);
      } catch (e) {
        return Left<Failure, List<FollowUpReminder>>(ServerFailure(e.toString()));
      }
    });
  }

  @override
  Future<Either<Failure, Unit>> addFollowUpReminder(FollowUpReminder reminder) async {
    try {
      final DocumentSnapshot<Map<String, dynamic>> patientDoc = await firestore.collection('patients').doc(reminder.patientId).get();
      final Map<String, dynamic>? data = patientDoc.data();
      final String barangay = data?['barangay'] as String? ?? '';

      final FollowUpReminderModel model = FollowUpReminderModel(
        id: '',
        patientId: reminder.patientId,
        barangay: barangay,
        dueDate: reminder.dueDate,
        taskDescription: reminder.taskDescription,
        isCompleted: reminder.isCompleted,
      );

      await firestore.collection('follow_up_reminders').add(model.toFirestore());
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> completeFollowUpReminder(String reminderId) async {
    try {
      await firestore.collection('follow_up_reminders').doc(reminderId).update(<String, dynamic>{'isCompleted': true});
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Referral>>> getPatientReferrals(String patientId) {
    return firestore
        .collection('referrals')
        .where('patientId', isEqualTo: patientId)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<ReferralModel> referrals = snapshot.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => ReferralModel.fromFirestore(doc)).toList();
        return Right<Failure, List<Referral>>(referrals);
      } catch (e) {
        return Left<Failure, List<Referral>>(ServerFailure(e.toString()));
      }
    });
  }

  @override
  Future<Either<Failure, Unit>> addReferral(Referral referral) async {
    try {
      final DocumentSnapshot<Map<String, dynamic>> patientDoc = await firestore.collection('patients').doc(referral.patientId).get();
      final Map<String, dynamic>? data = patientDoc.data();
      final String barangay = data?['barangay'] as String? ?? '';

      final ReferralModel model = ReferralModel(
        id: '',
        patientId: referral.patientId,
        barangay: barangay,
        reasonForReferral: referral.reasonForReferral,
        facility: referral.facility,
        date: referral.date,
        status: referral.status,
        outcome: referral.outcome,
      );
      await firestore.collection('referrals').add(model.toFirestore());
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateReferralStatus(String referralId, ReferralStatus status, String? outcome) async {
    try {
      await firestore.collection('referrals').doc(referralId).update(<String, dynamic>{
        'status': status.name,
        'outcome': outcome,
      });
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<HomeVisit>>> getHomeVisits(String barangay, {PatientCategory? category}) {
    Query<Map<String, dynamic>> query = firestore.collection('home_visits').where('barangay', isEqualTo: barangay);
    if (category != null) {
      query = query.where('patientCategory', isEqualTo: category.name);
    }

    return query.snapshots().map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<HomeVisitModel> visits = snapshot.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => HomeVisitModel.fromFirestore(doc)).toList();
        return Right<Failure, List<HomeVisit>>(visits);
      } catch (e) {
        return Left<Failure, List<HomeVisit>>(ServerFailure(e.toString()));
      }
    });
  }

  @override
  Stream<Either<Failure, List<HomeVisit>>> getPatientHomeVisits(String patientId) {
    return firestore
        .collection('home_visits')
        .where('patientId', isEqualTo: patientId)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<HomeVisitModel> visits = snapshot.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => HomeVisitModel.fromFirestore(doc)).toList();
        return Right<Failure, List<HomeVisit>>(visits);
      } catch (e) {
        return Left<Failure, List<HomeVisit>>(ServerFailure(e.toString()));
      }
    });
  }

  @override
  Future<Either<Failure, Unit>> addHomeVisit(HomeVisit visit) async {
    try {
      final HomeVisitModel model = HomeVisitModel(
        id: '',
        patientId: visit.patientId,
        staffId: visit.staffId,
        barangay: visit.barangay,
        date: visit.date,
        healthConcern: visit.healthConcern,
        intervention: visit.intervention,
        nextAction: visit.nextAction,
        patientCategory: visit.patientCategory,
      );
      await firestore.collection('home_visits').add(model.toFirestore());
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<MaternalRecord>>> getMaternalRecords(String patientId) {
    return firestore
        .collection('patients')
        .doc(patientId)
        .collection('maternal_records')
        .orderBy('lastMenstrualPeriod', descending: true)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<MaternalRecordModel> records = snapshot.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => MaternalRecordModel.fromFirestore(doc)).toList();
        return Right<Failure, List<MaternalRecord>>(records);
      } catch (e) {
        return Left<Failure, List<MaternalRecord>>(ServerFailure(e.toString()));
      }
    });
  }

  @override
  Future<Either<Failure, Unit>> addMaternalRecord(MaternalRecord record) async {
    try {
      final DocumentSnapshot<Map<String, dynamic>> patientDoc = await firestore.collection('patients').doc(record.patientId).get();
      final Map<String, dynamic>? data = patientDoc.data();
      final String barangay = data?['barangay'] as String? ?? '';

      final MaternalRecordModel model = MaternalRecordModel(
        id: '',
        patientId: record.patientId,
        lastMenstrualPeriod: record.lastMenstrualPeriod,
        estimatedDateOfDelivery: record.estimatedDateOfDelivery,
        gravida: record.gravida,
        para: record.para,
        abortion: record.abortion,
        livingChildren: record.livingChildren,
        riskFactors: record.riskFactors,
        isHighRisk: record.isHighRisk,
        status: record.status,
        barangay: barangay,
      );
      await firestore.collection('patients').doc(record.patientId).collection('maternal_records').add(model.toFirestore());
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateMaternalStatus(String recordId, PregnancyStatus status) async {
    // This requires knowing the patientId, but the interface usually assumes we can find it or it's a top-level collection if recordId is unique.
    // Given the patient-scoped sub-collection design, we might need patientId or a collectionGroup query.
    // For now, let's assume we use a collectionGroup or add patientId to the params if needed.
    // Better: query for the record if we don't have patientId.
    try {
      final QuerySnapshot<Map<String, dynamic>> query = await firestore
          .collectionGroup('maternal_records')
          .where(FieldPath.documentId, isEqualTo: recordId)
          .get();
      if (query.docs.isNotEmpty) {
        await query.docs.first.reference.update(<String, dynamic>{'status': status.name});
        return const Right<Failure, Unit>(unit);
      }
      return Left<Failure, Unit>(ServerFailure('Maternal record not found'));
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<ChildGrowthRecord>>> getChildGrowthRecords(String patientId) {
    return firestore
        .collection('patients')
        .doc(patientId)
        .collection('child_growth_records')
        .orderBy('date', descending: true)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) {
      try {
        final List<ChildGrowthRecordModel> records = snapshot.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => ChildGrowthRecordModel.fromFirestore(doc)).toList();
        return Right<Failure, List<ChildGrowthRecord>>(records);
      } catch (e) {
        return Left<Failure, List<ChildGrowthRecord>>(ServerFailure(e.toString()));
      }
    });
  }

  @override
  Future<Either<Failure, Unit>> addChildGrowthRecord(ChildGrowthRecord record) async {
    try {
      final DocumentSnapshot<Map<String, dynamic>> patientDoc = await firestore.collection('patients').doc(record.patientId).get();
      final Map<String, dynamic>? data = patientDoc.data();
      final String barangay = data?['barangay'] as String? ?? '';

      final ChildGrowthRecordModel model = ChildGrowthRecordModel(
        id: '',
        patientId: record.patientId,
        date: record.date,
        weightKg: record.weightKg,
        heightCm: record.heightCm,
        muac: record.muac,
        weightForAgeStatus: record.weightForAgeStatus,
        heightForAgeStatus: record.heightForAgeStatus,
        weightForHeightStatus: record.weightForHeightStatus,
        isStunted: record.isStunted,
        isWasted: record.isWasted,
        barangay: barangay,
      );
      await firestore.collection('patients').doc(record.patientId).collection('child_growth_records').add(model.toFirestore());
      return const Right<Failure, Unit>(unit);
    } catch (e) {
      return Left<Failure, Unit>(ServerFailure(e.toString()));
    }
  }
}
