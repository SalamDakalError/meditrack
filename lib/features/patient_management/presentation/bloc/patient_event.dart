part of 'patient_bloc.dart';

abstract class PatientEvent extends Equatable {
  const PatientEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class SearchPatientsEvent extends PatientEvent {
  final String query;
  final String barangay;
  const SearchPatientsEvent(this.query, this.barangay);

  @override
  List<Object?> get props => <Object?>[query, barangay];
}

class RegisterPatientEvent extends PatientEvent {
  final Patient patient;
  const RegisterPatientEvent(this.patient);

  @override
  List<Object?> get props => <Object?>[patient];
}

class GetPatientDetailsEvent extends PatientEvent {
  final String patientId;
  const GetPatientDetailsEvent(this.patientId);

  @override
  List<Object?> get props => <Object?>[patientId];
}
