import 'package:equatable/equatable.dart';

class Immunization extends Equatable {
  final String id;
  final String patientId;
  final String vaccineName;
  final int doseNumber;
  final DateTime dateAdministered;
  final String administeredBy;
  final String? batchNumber;
  final DateTime? nextDoseDate;
  final String barangay;

  const Immunization({
    required this.id,
    required this.patientId,
    required this.vaccineName,
    required this.doseNumber,
    required this.dateAdministered,
    required this.administeredBy,
    this.batchNumber,
    this.nextDoseDate,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        patientId,
        vaccineName,
        doseNumber,
        dateAdministered,
        administeredBy,
        batchNumber,
        nextDoseDate,
        barangay,
      ];
}
