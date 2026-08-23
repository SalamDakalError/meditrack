import 'package:equatable/equatable.dart';
import 'vitals.dart';

class Consultation extends Equatable {
  final String id;
  final String patientId;
  final DateTime date;
  final String chiefComplaint;
  final String historyOfPresentIllness;
  final Vitals? vitals;
  final String physicalExamination;
  final String diagnosis;
  final String plan;
  final String createdBy;
  final String barangay;

  const Consultation({
    required this.id,
    required this.patientId,
    required this.date,
    required this.chiefComplaint,
    required this.historyOfPresentIllness,
    this.vitals,
    required this.physicalExamination,
    required this.diagnosis,
    required this.plan,
    required this.createdBy,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        patientId,
        date,
        chiefComplaint,
        historyOfPresentIllness,
        vitals,
        physicalExamination,
        diagnosis,
        plan,
        createdBy,
        barangay,
      ];
}
