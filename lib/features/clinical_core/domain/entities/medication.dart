import 'package:equatable/equatable.dart';

class Medication extends Equatable {
  final String id;
  final String patientId;
  final String name;
  final String dosage;
  final String frequency;
  final DateTime startDate;
  final DateTime? endDate;
  final String? instructions;
  final bool isActive;
  final String barangay;

  const Medication({
    required this.id,
    required this.patientId,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.startDate,
    this.endDate,
    this.instructions,
    required this.isActive,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        patientId,
        name,
        dosage,
        frequency,
        startDate,
        endDate,
        instructions,
        isActive,
        barangay,
      ];
}
