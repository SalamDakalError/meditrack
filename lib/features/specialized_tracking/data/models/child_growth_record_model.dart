import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/child_growth_record.dart';

class ChildGrowthRecordModel extends ChildGrowthRecord {
  const ChildGrowthRecordModel({
    required super.id,
    required super.patientId,
    required super.date,
    required super.weightKg,
    required super.heightCm,
    super.muac,
    required super.weightForAgeStatus,
    required super.heightForAgeStatus,
    required super.weightForHeightStatus,
    required super.isStunted,
    required super.isWasted,
    required super.barangay,
  });

  factory ChildGrowthRecordModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return ChildGrowthRecordModel(
      id: doc.id,
      patientId: (data['patientId'] as String?) ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      weightKg: (data['weightKg'] as num?)?.toDouble() ?? 0.0,
      heightCm: (data['heightCm'] as num?)?.toDouble() ?? 0.0,
      muac: (data['muac'] as num?)?.toDouble(),
      weightForAgeStatus: (data['weightForAgeStatus'] as String?) ?? '',
      heightForAgeStatus: (data['heightForAgeStatus'] as String?) ?? '',
      weightForHeightStatus: (data['weightForHeightStatus'] as String?) ?? '',
      isStunted: (data['isStunted'] as bool?) ?? false,
      isWasted: (data['isWasted'] as bool?) ?? false,
      barangay: data['barangay'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'date': Timestamp.fromDate(date),
      'weightKg': weightKg,
      'heightCm': heightCm,
      'muac': muac,
      'weightForAgeStatus': weightForAgeStatus,
      'heightForAgeStatus': heightForAgeStatus,
      'weightForHeightStatus': weightForHeightStatus,
      'isStunted': isStunted,
      'isWasted': isWasted,
      'barangay': barangay,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
