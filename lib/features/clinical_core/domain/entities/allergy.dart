import 'package:equatable/equatable.dart';

class Allergy extends Equatable {
  final String id;
  final String patientId;
  final String allergen;
  final String reaction;
  final String severity;
  final String barangay;

  const Allergy({
    required this.id,
    required this.patientId,
    required this.allergen,
    required this.reaction,
    required this.severity,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[id, patientId, allergen, reaction, severity, barangay];
}
