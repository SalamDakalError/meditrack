import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/allergy.dart';

class AllergyModel extends Allergy {
  const AllergyModel({
    required super.id,
    required super.patientId,
    required super.allergen,
    required super.reaction,
    required super.severity,
    required super.barangay,
  });

  factory AllergyModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return AllergyModel(
      id: doc.id,
      patientId: data['patientId'] as String? ?? '',
      allergen: data['allergen'] as String? ?? '',
      reaction: data['reaction'] as String? ?? '',
      severity: data['severity'] as String? ?? '',
      barangay: data['barangay'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'allergen': allergen,
      'reaction': reaction,
      'severity': severity,
      'barangay': barangay,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  factory AllergyModel.fromEntity(Allergy allergy) {
    return AllergyModel(
      id: allergy.id,
      patientId: allergy.patientId,
      allergen: allergy.allergen,
      reaction: allergy.reaction,
      severity: allergy.severity,
      barangay: allergy.barangay,
    );
  }
}
