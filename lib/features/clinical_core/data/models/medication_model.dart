import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/medication.dart';

class MedicationModel extends Medication {
  const MedicationModel({
    required super.id,
    required super.patientId,
    required super.name,
    required super.dosage,
    required super.frequency,
    required super.startDate,
    super.endDate,
    super.instructions,
    required super.isActive,
    required super.barangay,
  });

  factory MedicationModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return MedicationModel(
      id: doc.id,
      patientId: data['patientId'] as String? ?? '',
      name: data['name'] as String? ?? '',
      dosage: data['dosage'] as String? ?? '',
      frequency: data['frequency'] as String? ?? '',
      startDate: (data['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDate: (data['endDate'] as Timestamp?)?.toDate(),
      instructions: data['instructions'] as String?,
      isActive: data['isActive'] as bool? ?? true,
      barangay: data['barangay'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'name': name,
      'dosage': dosage,
      'frequency': frequency,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': endDate != null ? Timestamp.fromDate(endDate!) : null,
      'instructions': instructions,
      'isActive': isActive,
      'barangay': barangay,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  factory MedicationModel.fromEntity(Medication med) {
    return MedicationModel(
      id: med.id,
      patientId: med.patientId,
      name: med.name,
      dosage: med.dosage,
      frequency: med.frequency,
      startDate: med.startDate,
      endDate: med.endDate,
      instructions: med.instructions,
      isActive: med.isActive,
      barangay: med.barangay,
    );
  }
}
