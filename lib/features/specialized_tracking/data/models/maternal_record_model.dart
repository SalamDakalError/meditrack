import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/maternal_record.dart';

class MaternalRecordModel extends MaternalRecord {
  const MaternalRecordModel({
    required super.id,
    required super.patientId,
    required super.lastMenstrualPeriod,
    required super.estimatedDateOfDelivery,
    required super.gravida,
    required super.para,
    required super.abortion,
    required super.livingChildren,
    required super.riskFactors,
    required super.isHighRisk,
    required super.status,
    required super.barangay,
  });

  factory MaternalRecordModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return MaternalRecordModel(
      id: doc.id,
      patientId: (data['patientId'] as String?) ?? '',
      lastMenstrualPeriod: (data['lastMenstrualPeriod'] as Timestamp?)?.toDate() ?? DateTime.now(),
      estimatedDateOfDelivery: (data['estimatedDateOfDelivery'] as Timestamp?)?.toDate() ?? DateTime.now(),
      gravida: (data['gravida'] as num?)?.toInt() ?? 0,
      para: (data['para'] as num?)?.toInt() ?? 0,
      abortion: (data['abortion'] as num?)?.toInt() ?? 0,
      livingChildren: (data['livingChildren'] as num?)?.toInt() ?? 0,
      riskFactors: List<String>.from(data['riskFactors'] as Iterable<dynamic>? ?? <dynamic>[]),
      isHighRisk: (data['isHighRisk'] as bool?) ?? false,
      status: PregnancyStatus.values.firstWhere(
        (PregnancyStatus e) => e.name == (data['status'] as String?),
        orElse: () => PregnancyStatus.active,
      ),
      barangay: data['barangay'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'lastMenstrualPeriod': Timestamp.fromDate(lastMenstrualPeriod),
      'estimatedDateOfDelivery': Timestamp.fromDate(estimatedDateOfDelivery),
      'gravida': gravida,
      'para': para,
      'abortion': abortion,
      'livingChildren': livingChildren,
      'riskFactors': riskFactors,
      'isHighRisk': isHighRisk,
      'status': status.name,
      'barangay': barangay,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
