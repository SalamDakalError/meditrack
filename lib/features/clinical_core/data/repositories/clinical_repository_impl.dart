import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/allergy.dart';
import '../../domain/entities/consultation.dart';
import '../../domain/entities/immunization.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/clinical_repository.dart';
import '../datasources/clinical_remote_data_source.dart';
import '../models/allergy_model.dart';
import '../models/consultation_model.dart';
import '../models/immunization_model.dart';
import '../models/medication_model.dart';

@LazySingleton(as: ClinicalRepository)
class ClinicalRepositoryImpl implements ClinicalRepository {
  final ClinicalRemoteDataSource remoteDataSource;
  final FirebaseFirestore firestore;

  ClinicalRepositoryImpl(this.remoteDataSource, this.firestore);

  Future<String> _getPatientBarangay(String patientId) async {
    final DocumentSnapshot<Map<String, dynamic>> patientDoc = await firestore.collection('patients').doc(patientId).get();
    final Map<String, dynamic>? data = patientDoc.data();
    return data?['barangay'] as String? ?? '';
  }

  @override
  Future<Either<Failure, String>> addConsultation(Consultation consultation) async {
    try {
      final String barangay = await _getPatientBarangay(consultation.patientId);
      final ConsultationModel model = ConsultationModel(
        id: consultation.id,
        patientId: consultation.patientId,
        date: consultation.date,
        chiefComplaint: consultation.chiefComplaint,
        historyOfPresentIllness: consultation.historyOfPresentIllness,
        vitals: consultation.vitals,
        physicalExamination: consultation.physicalExamination,
        diagnosis: consultation.diagnosis,
        plan: consultation.plan,
        createdBy: consultation.createdBy,
        barangay: barangay,
      );
      final String id = await remoteDataSource.addConsultation(model);
      return Right<Failure, String>(id);
    } on FirebaseException catch (e) {
      return Left<Failure, String>(ServerFailure(e.message ?? 'Failed to add consultation'));
    } catch (e) {
      return Left<Failure, String>(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Consultation>>> getConsultations(String patientId) {
    return remoteDataSource.getConsultations(patientId).map(
      (List<ConsultationModel> list) => Right<Failure, List<Consultation>>(list),
    ).handleError((Object error) {
      if (error is FirebaseException) {
        return Left<Failure, List<Consultation>>(ServerFailure(error.message ?? 'Failed to fetch consultations'));
      }
      return Left<Failure, List<Consultation>>(UnknownFailure(error.toString()));
    });
  }

  @override
  Future<Either<Failure, String>> addMedication(Medication medication) async {
    try {
      final String barangay = await _getPatientBarangay(medication.patientId);
      final MedicationModel model = MedicationModel(
        id: medication.id,
        patientId: medication.patientId,
        name: medication.name,
        dosage: medication.dosage,
        frequency: medication.frequency,
        startDate: medication.startDate,
        endDate: medication.endDate,
        instructions: medication.instructions,
        isActive: medication.isActive,
        barangay: barangay,
      );
      final String id = await remoteDataSource.addMedication(model);
      return Right<Failure, String>(id);
    } on FirebaseException catch (e) {
      return Left<Failure, String>(ServerFailure(e.message ?? 'Failed to add medication'));
    } catch (e) {
      return Left<Failure, String>(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Medication>>> getMedications(String patientId) {
    return remoteDataSource.getMedications(patientId).map(
      (List<MedicationModel> list) => Right<Failure, List<Medication>>(list),
    ).handleError((Object error) {
      if (error is FirebaseException) {
        return Left<Failure, List<Medication>>(ServerFailure(error.message ?? 'Failed to fetch medications'));
      }
      return Left<Failure, List<Medication>>(UnknownFailure(error.toString()));
    });
  }

  @override
  Future<Either<Failure, String>> addAllergy(Allergy allergy) async {
    try {
      final String barangay = await _getPatientBarangay(allergy.patientId);
      final AllergyModel model = AllergyModel(
        id: allergy.id,
        patientId: allergy.patientId,
        allergen: allergy.allergen,
        reaction: allergy.reaction,
        severity: allergy.severity,
        barangay: barangay,
      );
      final String id = await remoteDataSource.addAllergy(model);
      return Right<Failure, String>(id);
    } on FirebaseException catch (e) {
      return Left<Failure, String>(ServerFailure(e.message ?? 'Failed to add allergy'));
    } catch (e) {
      return Left<Failure, String>(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Allergy>>> getAllergies(String patientId) {
    return remoteDataSource.getAllergies(patientId).map(
      (List<AllergyModel> list) => Right<Failure, List<Allergy>>(list),
    ).handleError((Object error) {
      if (error is FirebaseException) {
        return Left<Failure, List<Allergy>>(ServerFailure(error.message ?? 'Failed to fetch allergies'));
      }
      return Left<Failure, List<Allergy>>(UnknownFailure(error.toString()));
    });
  }

  @override
  Future<Either<Failure, String>> addImmunization(Immunization immunization) async {
    try {
      final String barangay = await _getPatientBarangay(immunization.patientId);
      final ImmunizationModel model = ImmunizationModel(
        id: immunization.id,
        patientId: immunization.patientId,
        vaccineName: immunization.vaccineName,
        doseNumber: immunization.doseNumber,
        dateAdministered: immunization.dateAdministered,
        administeredBy: immunization.administeredBy,
        batchNumber: immunization.batchNumber,
        nextDoseDate: immunization.nextDoseDate,
        barangay: barangay,
      );
      final String id = await remoteDataSource.addImmunization(model);
      return Right<Failure, String>(id);
    } on FirebaseException catch (e) {
      return Left<Failure, String>(ServerFailure(e.message ?? 'Failed to add immunization'));
    } catch (e) {
      return Left<Failure, String>(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Immunization>>> getImmunizations(String patientId) {
    return remoteDataSource.getImmunizations(patientId).map(
      (List<ImmunizationModel> list) => Right<Failure, List<Immunization>>(list),
    ).handleError((Object error) {
      if (error is FirebaseException) {
        return Left<Failure, List<Immunization>>(ServerFailure(error.message ?? 'Failed to fetch immunizations'));
      }
      return Left<Failure, List<Immunization>>(UnknownFailure(error.toString()));
    });
  }
}
