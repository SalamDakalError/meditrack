import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/consultation.dart';
import '../repositories/clinical_repository.dart';

@lazySingleton
class AddConsultation implements UseCase<String, Consultation> {
  final ClinicalRepository repository;

  AddConsultation(this.repository);

  @override
  Future<Either<Failure, String>> call(Consultation params) async {
    return await repository.addConsultation(params);
  }
}
