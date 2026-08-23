import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/survey.dart';
import '../entities/report_summary.dart';

abstract class ReportingRepository {
  Future<Either<Failure, void>> submitSurvey(Survey survey);
  Future<Either<Failure, ReportSummary>> getBarangayReport(String barangay, DateTime month);
}
