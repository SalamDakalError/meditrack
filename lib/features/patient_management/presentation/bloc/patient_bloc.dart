import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/patient.dart';
import '../../domain/usecases/get_patient_by_id.dart';
import '../../domain/usecases/register_patient.dart';
import '../../domain/usecases/search_patients.dart';

part 'patient_event.dart';
part 'patient_state.dart';

@injectable
class PatientBloc extends Bloc<PatientEvent, PatientState> {
  final SearchPatients searchPatients;
  final RegisterPatient registerPatient;
  final GetPatientById getPatientById;

  PatientBloc({
    required this.searchPatients,
    required this.registerPatient,
    required this.getPatientById,
  }) : super(PatientInitial()) {
    on<SearchPatientsEvent>(_onSearchPatients);
    on<RegisterPatientEvent>(_onRegisterPatient);
    on<GetPatientDetailsEvent>(_onGetPatientDetails);
  }

  Future<void> _onSearchPatients(
    SearchPatientsEvent event,
    Emitter<PatientState> emit,
  ) async {
    emit(PatientLoading());
    final Either<Failure, List<Patient>> result = await searchPatients(
      SearchPatientsParams(query: event.query, barangay: event.barangay),
    );
    result.fold(
      (Failure failure) => emit(PatientError(failure.message)),
      (List<Patient> patients) => emit(PatientSearchSuccess(patients)),
    );
  }

  Future<void> _onRegisterPatient(
    RegisterPatientEvent event,
    Emitter<PatientState> emit,
  ) async {
    emit(PatientLoading());
    final Either<Failure, String> result = await registerPatient(event.patient);
    result.fold(
      (Failure failure) => emit(PatientError(failure.message)),
      (String id) => emit(const PatientActionSuccess('Patient registered successfully')),
    );
  }

  Future<void> _onGetPatientDetails(
    GetPatientDetailsEvent event,
    Emitter<PatientState> emit,
  ) async {
    emit(PatientLoading());
    final Either<Failure, Patient> result = await getPatientById(event.patientId);
    result.fold(
      (Failure failure) => emit(PatientError(failure.message)),
      (Patient patient) => emit(PatientDetailsSuccess(patient)),
    );
  }
}
