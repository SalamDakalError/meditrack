import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/consultation.dart';
import '../entities/medication.dart';
import '../entities/allergy.dart';
import '../entities/immunization.dart';

abstract class ClinicalRepository {
  Future<Either<Failure, String>> addConsultation(Consultation consultation);
  Stream<Either<Failure, List<Consultation>>> getConsultations(String patientId);

  Future<Either<Failure, String>> addMedication(Medication medication);
  Stream<Either<Failure, List<Medication>>> getMedications(String patientId);

  Future<Either<Failure, String>> addAllergy(Allergy allergy);
  Stream<Either<Failure, List<Allergy>>> getAllergies(String patientId);

  Future<Either<Failure, String>> addImmunization(Immunization immunization);
  Stream<Either<Failure, List<Immunization>>> getImmunizations(String patientId);
}
