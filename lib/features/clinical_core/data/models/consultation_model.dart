import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/consultation.dart';
import 'vitals_model.dart';

class ConsultationModel extends Consultation {
  const ConsultationModel({
    required super.id,
    required super.patientId,
    required super.date,
    required super.chiefComplaint,
    required super.historyOfPresentIllness,
    required super.vitals,
    required super.physicalExamination,
    required super.diagnosis,
    required super.plan,
    required super.createdBy,
    required super.barangay,
  });

  factory ConsultationModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return ConsultationModel(
      id: doc.id,
      patientId: data['patientId'] as String? ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      chiefComplaint: data['chiefComplaint'] as String? ?? '',
      historyOfPresentIllness: data['historyOfPresentIllness'] as String? ?? '',
      vitals: data['vitals'] != null ? VitalsModel.fromMap(data['vitals'] as Map<String, dynamic>) : null,
      physicalExamination: data['physicalExamination'] as String? ?? '',
      diagnosis: data['diagnosis'] as String? ?? '',
      plan: data['plan'] as String? ?? '',
      createdBy: data['createdBy'] as String? ?? '',
      barangay: data['barangay'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'date': Timestamp.fromDate(date),
      'chiefComplaint': chiefComplaint,
      'historyOfPresentIllness': historyOfPresentIllness,
      'vitals': vitals != null ? VitalsModel.fromEntity(vitals!).toMap() : null,
      'physicalExamination': physicalExamination,
      'diagnosis': diagnosis,
      'plan': plan,
      'createdBy': createdBy,
      'barangay': barangay,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  factory ConsultationModel.fromEntity(Consultation consultation) {
    return ConsultationModel(
      id: consultation.id,
      patientId: consultation.patientId,
      date: consultation.date,
      chiefComplaint: consultation.chiefComplaint,
      historyOfPresentIllness: consultation.historyOfPresentIllness,
      vitals: consultation.vitals,
      physicalExamination: consultation.physicalExamination,
      diagnosis: consultation.diagnosis,
      plan: consultation.plan,
      createdBy: consultation.createdBy,
      barangay: consultation.barangay,
    );
  }
}
