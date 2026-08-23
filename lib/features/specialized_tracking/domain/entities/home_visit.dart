import 'package:equatable/equatable.dart';

enum PatientCategory { elderly, maternal, child, highRisk }

class HomeVisit extends Equatable {
  final String id;
  final String patientId;
  final String staffId;
  final String barangay;
  final DateTime date;
  final String healthConcern;
  final String intervention;
  final String nextAction;
  final PatientCategory patientCategory;

  const HomeVisit({
    required this.id,
    required this.patientId,
    required this.staffId,
    required this.barangay,
    required this.date,
    required this.healthConcern,
    required this.intervention,
    required this.nextAction,
    required this.patientCategory,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        patientId,
        staffId,
        barangay,
        date,
        healthConcern,
        intervention,
        nextAction,
        patientCategory,
      ];
}
