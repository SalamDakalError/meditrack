import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/patient.dart';
import '../../domain/repositories/patient_repository.dart';
import '../datasources/patient_remote_data_source.dart';
import '../models/patient_model.dart';

@LazySingleton(as: PatientRepository)
class PatientRepositoryImpl implements PatientRepository {
  final PatientRemoteDataSource remoteDataSource;

  PatientRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, String>> registerPatient(Patient patient) async {
    try {
      final PatientModel patientModel = PatientModel.fromEntity(patient);
      final String id = await remoteDataSource.registerPatient(patientModel);
      return Right<Failure, String>(id);
    } on FirebaseException catch (e) {
      return Left<Failure, String>(_mapFirebaseException(e));
    } catch (e) {
      return Left<Failure, String>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Patient>> getPatientById(String id) async {
    try {
      final PatientModel patientModel = await remoteDataSource.getPatientById(id);
      return Right<Failure, Patient>(patientModel);
    } on FirebaseException catch (e) {
      return Left<Failure, Patient>(_mapFirebaseException(e));
    } catch (e) {
      return Left<Failure, Patient>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Patient>>> searchPatients(String query, String barangay) async {
    try {
      final List<PatientModel> patients = await remoteDataSource.searchPatients(query, barangay);
      return Right<Failure, List<Patient>>(patients);
    } on FirebaseException catch (e) {
      return Left<Failure, List<Patient>>(_mapFirebaseException(e));
    } catch (e) {
      return Left<Failure, List<Patient>>(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updatePatient(Patient patient) async {
    try {
      final PatientModel patientModel = PatientModel.fromEntity(patient);
      await remoteDataSource.updatePatient(patientModel);
      return const Right<Failure, void>(null);
    } on FirebaseException catch (e) {
      return Left<Failure, void>(_mapFirebaseException(e));
    } catch (e) {
      return Left<Failure, void>(UnknownFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<Patient>>> getRecentPatients(String barangay) {
    return remoteDataSource.getRecentPatients(barangay).map(
      (List<PatientModel> patients) => Right<Failure, List<Patient>>(patients),
    ).handleError((Object error) {
      if (error is FirebaseException) {
        return Left<Failure, List<Patient>>(_mapFirebaseException(error));
      }
      return Left<Failure, List<Patient>>(UnknownFailure(error.toString()));
    });
  }

  Failure _mapFirebaseException(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return PermissionFailure(e.message ?? 'Permission denied');
      case 'unavailable':
        return NetworkFailure(e.message ?? 'Service unavailable');
      case 'not-found':
        return ServerFailure(e.message ?? 'Resource not found');
      default:
        return ServerFailure(e.message ?? 'Server error');
    }
  }
}
