import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/allergy.dart';
import '../repositories/clinical_repository.dart';

@lazySingleton
class AddAllergy implements UseCase<String, Allergy> {
  final ClinicalRepository repository;

  AddAllergy(this.repository);

  @override
  Future<Either<Failure, String>> call(Allergy params) async {
    return await repository.addAllergy(params);
  }
}
