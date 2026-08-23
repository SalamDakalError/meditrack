import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/patient.dart';
import '../repositories/patient_repository.dart';

@lazySingleton
class RegisterPatient implements UseCase<String, Patient> {
  final PatientRepository repository;

  RegisterPatient(this.repository);

  @override
  Future<Either<Failure, String>> call(Patient params) async {
    return await repository.registerPatient(params);
  }
}
