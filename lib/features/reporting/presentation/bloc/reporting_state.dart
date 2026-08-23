import 'package:equatable/equatable.dart';
import '../../domain/entities/report_summary.dart';

abstract class ReportingState extends Equatable {
  const ReportingState();
  @override
  List<Object?> get props => <Object?>[];
}

class ReportingInitial extends ReportingState {
  const ReportingInitial();
}

class ReportingLoading extends ReportingState {
  const ReportingLoading();
}

class SurveySubmittedSuccess extends ReportingState {
  const SurveySubmittedSuccess();
}

class ReportLoaded extends ReportingState {
  final ReportSummary summary;
  const ReportLoaded(this.summary);

  @override
  List<Object?> get props => <Object?>[summary];
}

class ReportingError extends ReportingState {
  final String message;
  const ReportingError(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}
