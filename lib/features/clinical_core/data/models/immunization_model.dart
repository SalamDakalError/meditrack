import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/immunization.dart';

class ImmunizationModel extends Immunization {
  const ImmunizationModel({
    required super.id,
    required super.patientId,
    required super.vaccineName,
    required super.doseNumber,
    required super.dateAdministered,
    required super.administeredBy,
    super.batchNumber,
    super.nextDoseDate,
    required super.barangay,
  });

  factory ImmunizationModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return ImmunizationModel(
      id: doc.id,
      patientId: data['patientId'] as String? ?? '',
      vaccineName: data['vaccineName'] as String? ?? '',
      doseNumber: data['doseNumber'] as int? ?? 0,
      dateAdministered: (data['dateAdministered'] as Timestamp?)?.toDate() ?? DateTime.now(),
      administeredBy: data['administeredBy'] as String? ?? '',
      batchNumber: data['batchNumber'] as String?,
      nextDoseDate: (data['nextDoseDate'] as Timestamp?)?.toDate(),
      barangay: data['barangay'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'vaccineName': vaccineName,
      'doseNumber': doseNumber,
      'dateAdministered': Timestamp.fromDate(dateAdministered),
      'administeredBy': administeredBy,
      'batchNumber': batchNumber,
      'nextDoseDate': nextDoseDate != null ? Timestamp.fromDate(nextDoseDate!) : null,
      'barangay': barangay,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  factory ImmunizationModel.fromEntity(Immunization immunization) {
    return ImmunizationModel(
      id: immunization.id,
      patientId: immunization.patientId,
      vaccineName: immunization.vaccineName,
      doseNumber: immunization.doseNumber,
      dateAdministered: immunization.dateAdministered,
      administeredBy: immunization.administeredBy,
      batchNumber: immunization.batchNumber,
      nextDoseDate: immunization.nextDoseDate,
      barangay: immunization.barangay,
    );
  }
}
