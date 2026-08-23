import 'package:equatable/equatable.dart';

enum PregnancyStatus { active, completed, terminated }

class MaternalRecord extends Equatable {
  final String id;
  final String patientId;
  final DateTime lastMenstrualPeriod;
  final DateTime estimatedDateOfDelivery;
  final int gravida;
  final int para;
  final int abortion;
  final int livingChildren;
  final List<String> riskFactors;
  final bool isHighRisk;
  final PregnancyStatus status;
  final String barangay;

  const MaternalRecord({
    required this.id,
    required this.patientId,
    required this.lastMenstrualPeriod,
    required this.estimatedDateOfDelivery,
    required this.gravida,
    required this.para,
    required this.abortion,
    required this.livingChildren,
    required this.riskFactors,
    required this.isHighRisk,
    required this.status,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        patientId,
        lastMenstrualPeriod,
        estimatedDateOfDelivery,
        gravida,
        para,
        abortion,
        livingChildren,
        riskFactors,
        isHighRisk,
        status,
        barangay,
      ];
}
