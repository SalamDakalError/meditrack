import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/survey.dart';

class SurveyModel extends Survey {
  const SurveyModel({
    super.id,
    required super.rating,
    super.comments,
    required super.createdAt,
    required super.barangay,
  });

  factory SurveyModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return SurveyModel(
      id: doc.id,
      rating: data['rating'] as int? ?? 0,
      comments: data['comments'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      barangay: data['barangay'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'rating': rating,
      'comments': comments,
      'createdAt': FieldValue.serverTimestamp(),
      'barangay': barangay,
    };
  }
}
