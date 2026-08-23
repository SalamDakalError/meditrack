import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/report_summary.dart';
import '../../domain/entities/survey.dart';
import '../../domain/repositories/reporting_repository.dart';
import '../models/survey_model.dart';

@LazySingleton(as: ReportingRepository)
class ReportingRepositoryImpl implements ReportingRepository {
  final FirebaseFirestore firestore;

  ReportingRepositoryImpl(this.firestore);

  @override
  Future<Either<Failure, void>> submitSurvey(Survey survey) async {
    try {
      final SurveyModel surveyModel = SurveyModel(
        rating: survey.rating,
        comments: survey.comments,
        createdAt: survey.createdAt,
        barangay: survey.barangay,
      );
      await firestore.collection('satisfaction_surveys').add(surveyModel.toFirestore());
      return const Right<Failure, void>(null);
    } catch (e) {
      return Left<Failure, void>(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ReportSummary>> getBarangayReport(String barangay, DateTime month) async {
    try {
      // For this phase, we aggregate client-side or assume a report_summaries collection exists.
      // Given the requirement: "Built as read-only aggregation queries or scheduled Cloud Functions writing to a report_summaries collection"
      // I will implement a client-side aggregation for now to satisfy the "Monthly consultation count" and "Follow-up rate"
      // while acknowledging that in production, a Cloud Function is better.

      final DateTime startOfMonth = DateTime(month.year, month.month, 1);
      final DateTime endOfMonth = DateTime(month.year, month.month + 1, 0, 23, 59, 59);

      // 1. Monthly Consultations
      // Note: Consultations are sub-collections of patients. This requires a collectionGroup query.
      final QuerySnapshot<Map<String, dynamic>> consultationsQuery = await firestore
          .collectionGroup('consultations')
          .where('barangay', isEqualTo: barangay) // Requires 'barangay' field in consultation
          .where('createdAt', isGreaterThanOrEqualTo: startOfMonth)
          .where('createdAt', isLessThanOrEqualTo: endOfMonth)
          .get();
      
      final int monthlyConsultations = consultationsQuery.docs.length;

      // 2. Follow-up completion rate
      final QuerySnapshot<Map<String, dynamic>> remindersQuery = await firestore
          .collection('follow_up_reminders')
          .where('barangay', isEqualTo: barangay)
          .where('dueDate', isGreaterThanOrEqualTo: startOfMonth)
          .where('dueDate', isLessThanOrEqualTo: endOfMonth)
          .get();

      int completed = 0;
      final int totalReminders = remindersQuery.docs.length;

      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc in remindersQuery.docs) {
        if (doc.data()['isCompleted'] == true) {
          completed++;
        }
      }

      final double followUpRate = totalReminders > 0 ? (completed / totalReminders) * 100 : 0.0;

      // 3. Survey Aggregation
      final QuerySnapshot<Map<String, dynamic>> surveysQuery = await firestore
          .collection('satisfaction_surveys')
          .where('barangay', isEqualTo: barangay)
          .where('createdAt', isGreaterThanOrEqualTo: startOfMonth)
          .where('createdAt', isLessThanOrEqualTo: endOfMonth)
          .get();

      final Map<int, int> distribution = <int, int>{1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
      double totalRating = 0;
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc in surveysQuery.docs) {
        final int rating = doc.data()['rating'] as int? ?? 0;
        if (rating >= 1 && rating <= 5) {
          distribution[rating] = (distribution[rating] ?? 0) + 1;
          totalRating += rating;
        }
      }

      final double avgRating = surveysQuery.docs.isNotEmpty ? totalRating / surveysQuery.docs.length : 0.0;

      return Right<Failure, ReportSummary>(ReportSummary(
        monthlyConsultations: monthlyConsultations,
        followUpCompletionRate: followUpRate,
        surveyRatingDistribution: distribution,
        averageSurveyRating: avgRating,
        barangay: barangay,
        reportMonth: month,
      ));
    } catch (e) {
      // ignore: avoid_print
      print('Report Error: $e');
      return Left<Failure, ReportSummary>(ServerFailure(e.toString()));
    }
  }
}
