import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/report_summary.dart';
import '../entities/survey.dart';
import '../repositories/reporting_repository.dart';

@lazySingleton
class SubmitSurveyUseCase implements UseCase<void, Survey> {
  final ReportingRepository repository;

  SubmitSurveyUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(Survey params) {
    return repository.submitSurvey(params);
  }
}

@lazySingleton
class GetBarangayReportUseCase implements UseCase<ReportSummary, GetReportParams> {
  final ReportingRepository repository;

  GetBarangayReportUseCase(this.repository);

  @override
  Future<Either<Failure, ReportSummary>> call(GetReportParams params) {
    return repository.getBarangayReport(params.barangay, params.month);
  }
}

class GetReportParams {
  final String barangay;
  final DateTime month;

  GetReportParams({required this.barangay, required this.month});
}
