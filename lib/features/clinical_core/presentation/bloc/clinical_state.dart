part of 'clinical_bloc.dart';

abstract class ClinicalState extends Equatable {
  const ClinicalState();

  @override
  List<Object?> get props => <Object?>[];
}

class ClinicalInitial extends ClinicalState {}

class ClinicalLoading extends ClinicalState {}

class ClinicalDataLoaded extends ClinicalState {
  final List<Consultation> consultations;
  final List<Medication> medications;
  final List<Allergy> allergies;
  final List<Immunization> immunizations;

  const ClinicalDataLoaded({
    this.consultations = const <Consultation>[],
    this.medications = const <Medication>[],
    this.allergies = const <Allergy>[],
    this.immunizations = const <Immunization>[],
  });

  @override
  List<Object?> get props => <Object?>[consultations, medications, allergies, immunizations];

  ClinicalDataLoaded copyWith({
    List<Consultation>? consultations,
    List<Medication>? medications,
    List<Allergy>? allergies,
    List<Immunization>? immunizations,
  }) {
    return ClinicalDataLoaded(
      consultations: consultations ?? this.consultations,
      medications: medications ?? this.medications,
      allergies: allergies ?? this.allergies,
      immunizations: immunizations ?? this.immunizations,
    );
  }
}

class ClinicalActionSuccess extends ClinicalState {
  final String message;
  const ClinicalActionSuccess(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}

class ClinicalError extends ClinicalState {
  final String message;
  const ClinicalError(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}
