import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/report_summary.dart';
import '../../domain/usecases/reporting_usecases.dart';
import 'reporting_event.dart';
import 'reporting_state.dart';

@injectable
class ReportingBloc extends Bloc<ReportingEvent, ReportingState> {
  final SubmitSurveyUseCase submitSurveyUseCase;
  final GetBarangayReportUseCase getBarangayReportUseCase;

  ReportingBloc({
    required this.submitSurveyUseCase,
    required this.getBarangayReportUseCase,
  }) : super(ReportingInitial()) {
    on<SubmitSurveyEvent>((SubmitSurveyEvent event, Emitter<ReportingState> emit) async {
      emit(ReportingLoading());
      final Either<Failure, void> result = await submitSurveyUseCase(event.survey);
      result.fold(
        (Failure failure) => emit(ReportingError('Failed to submit survey')),
        (void _) => emit(SurveySubmittedSuccess()),
      );
    });

    on<LoadReportEvent>((LoadReportEvent event, Emitter<ReportingState> emit) async {
      emit(ReportingLoading());
      final Either<Failure, ReportSummary> result = await getBarangayReportUseCase(
        GetReportParams(barangay: event.barangay, month: event.month),
      );
      result.fold(
        (Failure failure) => emit(ReportingError('Failed to load report')),
        (ReportSummary summary) => emit(ReportLoaded(summary)),
      );
    });
  }
}
