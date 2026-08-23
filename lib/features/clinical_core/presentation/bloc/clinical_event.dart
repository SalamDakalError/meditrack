part of 'clinical_bloc.dart';

abstract class ClinicalEvent extends Equatable {
  const ClinicalEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoadClinicalDataEvent extends ClinicalEvent {
  final String patientId;
  const LoadClinicalDataEvent(this.patientId);

  @override
  List<Object?> get props => <Object?>[patientId];
}

class AddConsultationEvent extends ClinicalEvent {
  final Consultation consultation;
  const AddConsultationEvent(this.consultation);

  @override
  List<Object?> get props => <Object?>[consultation];
}

class AddMedicationEvent extends ClinicalEvent {
  final Medication medication;
  const AddMedicationEvent(this.medication);

  @override
  List<Object?> get props => <Object?>[medication];
}

class AddAllergyEvent extends ClinicalEvent {
  final Allergy allergy;
  const AddAllergyEvent(this.allergy);

  @override
  List<Object?> get props => <Object?>[allergy];
}

class AddImmunizationEvent extends ClinicalEvent {
  final Immunization immunization;
  const AddImmunizationEvent(this.immunization);

  @override
  List<Object?> get props => <Object?>[immunization];
}
