import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/allergy.dart';
import '../../domain/entities/consultation.dart';
import '../../domain/entities/immunization.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/clinical_repository.dart';
import '../../domain/usecases/add_allergy.dart';
import '../../domain/usecases/add_consultation.dart';
import '../../domain/usecases/add_immunization.dart';
import '../../domain/usecases/add_medication.dart';

part 'clinical_event.dart';
part 'clinical_state.dart';

@injectable
class ClinicalBloc extends Bloc<ClinicalEvent, ClinicalState> {
  final ClinicalRepository repository;
  final AddConsultation addConsultation;
  final AddMedication addMedication;
  final AddAllergy addAllergy;
  final AddImmunization addImmunization;

  StreamSubscription<Either<Failure, List<Consultation>>>? _consultationsSubscription;
  StreamSubscription<Either<Failure, List<Medication>>>? _medicationsSubscription;
  StreamSubscription<Either<Failure, List<Allergy>>>? _allergiesSubscription;
  StreamSubscription<Either<Failure, List<Immunization>>>? _immunizationsSubscription;

  ClinicalBloc({
    required this.repository,
    required this.addConsultation,
    required this.addMedication,
    required this.addAllergy,
    required this.addImmunization,
  }) : super(ClinicalInitial()) {
    on<LoadClinicalDataEvent>(_onLoadClinicalData);
    on<AddConsultationEvent>(_onAddConsultation);
    on<AddMedicationEvent>(_onAddMedication);
    on<AddAllergyEvent>(_onAddAllergy);
    on<AddImmunizationEvent>(_onAddImmunization);
  }

  Future<void> _onLoadClinicalData(
    LoadClinicalDataEvent event,
    Emitter<ClinicalState> emit,
  ) async {
    emit(ClinicalLoading());

    await _consultationsSubscription?.cancel();
    await _medicationsSubscription?.cancel();
    await _allergiesSubscription?.cancel();
    await _immunizationsSubscription?.cancel();

    // Initial state with empty lists
    emit(const ClinicalDataLoaded());

    _consultationsSubscription = repository.getConsultations(event.patientId).listen((Either<Failure, List<Consultation>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<Consultation> data) {
          if (state is ClinicalDataLoaded) {
            emit((state as ClinicalDataLoaded).copyWith(consultations: data));
          }
        },
      );
    });

    _medicationsSubscription = repository.getMedications(event.patientId).listen((Either<Failure, List<Medication>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<Medication> data) {
          if (state is ClinicalDataLoaded) {
            emit((state as ClinicalDataLoaded).copyWith(medications: data));
          }
        },
      );
    });

    _allergiesSubscription = repository.getAllergies(event.patientId).listen((Either<Failure, List<Allergy>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<Allergy> data) {
          if (state is ClinicalDataLoaded) {
            emit((state as ClinicalDataLoaded).copyWith(allergies: data));
          }
        },
      );
    });

    _immunizationsSubscription = repository.getImmunizations(event.patientId).listen((Either<Failure, List<Immunization>> result) {
      result.fold(
        (Failure failure) => addError(failure),
        (List<Immunization> data) {
          if (state is ClinicalDataLoaded) {
            emit((state as ClinicalDataLoaded).copyWith(immunizations: data));
          }
        },
      );
    });
  }

  Future<void> _onAddConsultation(
    AddConsultationEvent event,
    Emitter<ClinicalState> emit,
  ) async {
    final Either<Failure, String> result = await addConsultation(event.consultation);
    result.fold(
      (Failure failure) => emit(ClinicalError(failure.message)),
      (String _) => emit(const ClinicalActionSuccess('Consultation added successfully')),
    );
  }

  Future<void> _onAddMedication(
    AddMedicationEvent event,
    Emitter<ClinicalState> emit,
  ) async {
    final Either<Failure, String> result = await addMedication(event.medication);
    result.fold(
      (Failure failure) => emit(ClinicalError(failure.message)),
      (String _) => emit(const ClinicalActionSuccess('Medication added successfully')),
    );
  }

  Future<void> _onAddAllergy(
    AddAllergyEvent event,
    Emitter<ClinicalState> emit,
  ) async {
    final Either<Failure, String> result = await addAllergy(event.allergy);
    result.fold(
      (Failure failure) => emit(ClinicalError(failure.message)),
      (String _) => emit(const ClinicalActionSuccess('Allergy added successfully')),
    );
  }

  Future<void> _onAddImmunization(
    AddImmunizationEvent event,
    Emitter<ClinicalState> emit,
  ) async {
    final Either<Failure, String> result = await addImmunization(event.immunization);
    result.fold(
      (Failure failure) => emit(ClinicalError(failure.message)),
      (String _) => emit(const ClinicalActionSuccess('Immunization added successfully')),
    );
  }

  @override
  Future<void> close() {
    _consultationsSubscription?.cancel();
    _medicationsSubscription?.cancel();
    _allergiesSubscription?.cancel();
    _immunizationsSubscription?.cancel();
    return super.close();
  }
}
