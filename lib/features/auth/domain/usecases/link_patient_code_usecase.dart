import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class LinkPatientCodeUseCase {
  final AuthRepository repository;
  LinkPatientCodeUseCase(this.repository);
  Future<Either<Failure, Unit>> call(String patientCode) => repository.linkPatientCode(patientCode);
}
