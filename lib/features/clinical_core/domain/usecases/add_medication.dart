import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/medication.dart';
import '../repositories/clinical_repository.dart';

@lazySingleton
class AddMedication implements UseCase<String, Medication> {
  final ClinicalRepository repository;

  AddMedication(this.repository);

  @override
  Future<Either<Failure, String>> call(Medication params) async {
    return await repository.addMedication(params);
  }
}
