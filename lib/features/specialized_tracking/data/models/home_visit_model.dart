import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/home_visit.dart';

class HomeVisitModel extends HomeVisit {
  const HomeVisitModel({
    required super.id,
    required super.patientId,
    required super.staffId,
    required super.barangay,
    required super.date,
    required super.healthConcern,
    required super.intervention,
    required super.nextAction,
    required super.patientCategory,
  });

  factory HomeVisitModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return HomeVisitModel(
      id: doc.id,
      patientId: data['patientId'] as String? ?? '',
      staffId: data['staffId'] as String? ?? '',
      barangay: data['barangay'] as String? ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      healthConcern: data['healthConcern'] as String? ?? '',
      intervention: data['intervention'] as String? ?? '',
      nextAction: data['nextAction'] as String? ?? '',
      patientCategory: PatientCategory.values.firstWhere(
        (PatientCategory e) => e.name == (data['patientCategory'] as String?),
        orElse: () => PatientCategory.highRisk,
      ),
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'staffId': staffId,
      'barangay': barangay,
      'date': Timestamp.fromDate(date),
      'healthConcern': healthConcern,
      'intervention': intervention,
      'nextAction': nextAction,
      'patientCategory': patientCategory.name,
    };
  }
}
