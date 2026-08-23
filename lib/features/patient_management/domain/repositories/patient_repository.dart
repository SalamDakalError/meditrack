import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/patient.dart';

abstract class PatientRepository {
  Future<Either<Failure, List<Patient>>> searchPatients(String query, String barangay);
  Future<Either<Failure, Patient>> getPatientById(String id);
  Future<Either<Failure, String>> registerPatient(Patient patient);
  Future<Either<Failure, void>> updatePatient(Patient patient);
  Stream<Either<Failure, List<Patient>>> getRecentPatients(String barangay);
}
