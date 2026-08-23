import 'package:equatable/equatable.dart';

class ChildGrowthRecord extends Equatable {
  final String id;
  final String patientId;
  final DateTime date;
  final double weightKg;
  final double heightCm;
  final double? muac;
  final String weightForAgeStatus;
  final String heightForAgeStatus;
  final String weightForHeightStatus;
  final bool isStunted;
  final bool isWasted;
  final String barangay;

  const ChildGrowthRecord({
    required this.id,
    required this.patientId,
    required this.date,
    required this.weightKg,
    required this.heightCm,
    this.muac,
    required this.weightForAgeStatus,
    required this.heightForAgeStatus,
    required this.weightForHeightStatus,
    required this.isStunted,
    required this.isWasted,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        patientId,
        date,
        weightKg,
        heightCm,
        muac,
        weightForAgeStatus,
        heightForAgeStatus,
        weightForHeightStatus,
        isStunted,
        isWasted,
        barangay,
      ];
}
