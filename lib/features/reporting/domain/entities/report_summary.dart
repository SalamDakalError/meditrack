import 'package:equatable/equatable.dart';

class ReportSummary extends Equatable {
  final int monthlyConsultations;
  final double followUpCompletionRate;
  final Map<int, int> surveyRatingDistribution;
  final double averageSurveyRating;
  final String barangay;
  final DateTime reportMonth;

  const ReportSummary({
    required this.monthlyConsultations,
    required this.followUpCompletionRate,
    required this.surveyRatingDistribution,
    required this.averageSurveyRating,
    required this.barangay,
    required this.reportMonth,
  });

  @override
  List<Object?> get props => <Object?>[
        monthlyConsultations,
        followUpCompletionRate,
        surveyRatingDistribution,
        averageSurveyRating,
        barangay,
        reportMonth,
      ];
}
