import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/referral.dart';

class ReferralModel extends Referral {
  const ReferralModel({
    required super.id,
    required super.patientId,
    required super.barangay,
    required super.reasonForReferral,
    required super.facility,
    required super.date,
    required super.status,
    super.outcome,
  });

  factory ReferralModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return ReferralModel(
      id: doc.id,
      patientId: data['patientId'] as String? ?? '',
      barangay: data['barangay'] as String? ?? '',
      reasonForReferral: data['reasonForReferral'] as String? ?? '',
      facility: data['facility'] as String? ?? '',
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      status: ReferralStatus.values.firstWhere(
        (ReferralStatus e) => e.name == (data['status'] as String?),
        orElse: () => ReferralStatus.pending,
      ),
      outcome: data['outcome'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'barangay': barangay,
      'reasonForReferral': reasonForReferral,
      'facility': facility,
      'date': Timestamp.fromDate(date),
      'status': status.name,
      'outcome': outcome,
    };
  }
}
