import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/immunization.dart';
import '../repositories/clinical_repository.dart';

@lazySingleton
class AddImmunization implements UseCase<String, Immunization> {
  final ClinicalRepository repository;

  AddImmunization(this.repository);

  @override
  Future<Either<Failure, String>> call(Immunization params) async {
    return await repository.addImmunization(params);
  }
}
