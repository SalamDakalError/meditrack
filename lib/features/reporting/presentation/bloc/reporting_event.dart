import 'package:equatable/equatable.dart';
import '../../domain/entities/survey.dart';

abstract class ReportingEvent extends Equatable {
  const ReportingEvent();
  @override
  List<Object?> get props => <Object?>[];
}

class SubmitSurveyEvent extends ReportingEvent {
  final Survey survey;
  const SubmitSurveyEvent(this.survey);

  @override
  List<Object?> get props => <Object?>[survey];
}

class LoadReportEvent extends ReportingEvent {
  final String barangay;
  final DateTime month;

  const LoadReportEvent({required this.barangay, required this.month});

  @override
  List<Object?> get props => <Object?>[barangay, month];
}
