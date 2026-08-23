import 'package:equatable/equatable.dart';

enum ReferralStatus { pending, completed, notCompleted }

class Referral extends Equatable {
  final String id;
  final String patientId;
  final String barangay;
  final String reasonForReferral;
  final String facility;
  final DateTime date;
  final ReferralStatus status;
  final String? outcome;

  const Referral({
    required this.id,
    required this.patientId,
    required this.barangay,
    required this.reasonForReferral,
    required this.facility,
    required this.date,
    required this.status,
    this.outcome,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        patientId,
        barangay,
        reasonForReferral,
        facility,
        date,
        status,
        outcome,
      ];
}
