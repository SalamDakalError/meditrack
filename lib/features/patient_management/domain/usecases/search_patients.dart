import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/patient.dart';
import '../repositories/patient_repository.dart';

class SearchPatientsParams extends Equatable {
  final String query;
  final String barangay;

  const SearchPatientsParams({required this.query, required this.barangay});

  @override
  List<Object?> get props => <Object?>[query, barangay];
}

@lazySingleton
class SearchPatients implements UseCase<List<Patient>, SearchPatientsParams> {
  final PatientRepository repository;

  SearchPatients(this.repository);

  @override
  Future<Either<Failure, List<Patient>>> call(SearchPatientsParams params) async {
    return await repository.searchPatients(params.query, params.barangay);
  }
}
