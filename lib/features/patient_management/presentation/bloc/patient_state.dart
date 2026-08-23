part of 'patient_bloc.dart';

abstract class PatientState extends Equatable {
  const PatientState();
  
  @override
  List<Object?> get props => <Object?>[];
}

class PatientInitial extends PatientState {}

class PatientLoading extends PatientState {}

class PatientSearchSuccess extends PatientState {
  final List<Patient> patients;
  const PatientSearchSuccess(this.patients);

  @override
  List<Object?> get props => <Object?>[patients];
}

class PatientDetailsSuccess extends PatientState {
  final Patient patient;
  const PatientDetailsSuccess(this.patient);

  @override
  List<Object?> get props => <Object?>[patient];
}

class PatientActionSuccess extends PatientState {
  final String message;
  const PatientActionSuccess(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}

class PatientError extends PatientState {
  final String message;
  const PatientError(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}
