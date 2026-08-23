// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:cloud_functions/cloud_functions.dart' as _i809;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:meditrack/core/di/firebase_module.dart' as _i936;
import 'package:meditrack/features/account_management/data/repositories/account_management_repository_impl.dart'
    as _i246;
import 'package:meditrack/features/account_management/domain/repositories/account_management_repository.dart'
    as _i980;
import 'package:meditrack/features/account_management/domain/usecases/account_management_usecases.dart'
    as _i287;
import 'package:meditrack/features/account_management/presentation/bloc/account_management_bloc.dart'
    as _i431;
import 'package:meditrack/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i212;
import 'package:meditrack/features/auth/data/repositories/auth_repository_impl.dart'
    as _i549;
import 'package:meditrack/features/auth/domain/repositories/auth_repository.dart'
    as _i1038;
import 'package:meditrack/features/auth/domain/usecases/link_patient_code_usecase.dart'
    as _i967;
import 'package:meditrack/features/auth/domain/usecases/login_usecase.dart'
    as _i852;
import 'package:meditrack/features/auth/domain/usecases/logout_usecase.dart'
    as _i468;
import 'package:meditrack/features/auth/domain/usecases/phone_auth_usecases.dart'
    as _i931;
import 'package:meditrack/features/auth/domain/usecases/register_usecase.dart'
    as _i1050;
import 'package:meditrack/features/auth/presentation/bloc/auth_bloc.dart'
    as _i17;
import 'package:meditrack/features/clinical_core/data/datasources/clinical_remote_data_source.dart'
    as _i407;
import 'package:meditrack/features/clinical_core/data/repositories/clinical_repository_impl.dart'
    as _i77;
import 'package:meditrack/features/clinical_core/domain/repositories/clinical_repository.dart'
    as _i342;
import 'package:meditrack/features/clinical_core/domain/usecases/add_allergy.dart'
    as _i249;
import 'package:meditrack/features/clinical_core/domain/usecases/add_consultation.dart'
    as _i983;
import 'package:meditrack/features/clinical_core/domain/usecases/add_immunization.dart'
    as _i333;
import 'package:meditrack/features/clinical_core/domain/usecases/add_medication.dart'
    as _i659;
import 'package:meditrack/features/clinical_core/presentation/bloc/clinical_bloc.dart'
    as _i116;
import 'package:meditrack/features/patient_management/data/datasources/patient_remote_data_source.dart'
    as _i722;
import 'package:meditrack/features/patient_management/data/repositories/patient_repository_impl.dart'
    as _i409;
import 'package:meditrack/features/patient_management/domain/repositories/patient_repository.dart'
    as _i485;
import 'package:meditrack/features/patient_management/domain/usecases/get_patient_by_id.dart'
    as _i1054;
import 'package:meditrack/features/patient_management/domain/usecases/register_patient.dart'
    as _i53;
import 'package:meditrack/features/patient_management/domain/usecases/search_patients.dart'
    as _i1005;
import 'package:meditrack/features/patient_management/presentation/bloc/patient_bloc.dart'
    as _i804;
import 'package:meditrack/features/reporting/data/repositories/reporting_repository_impl.dart'
    as _i98;
import 'package:meditrack/features/reporting/domain/repositories/reporting_repository.dart'
    as _i279;
import 'package:meditrack/features/reporting/domain/usecases/reporting_usecases.dart'
    as _i1062;
import 'package:meditrack/features/reporting/presentation/bloc/reporting_bloc.dart'
    as _i274;
import 'package:meditrack/features/specialized_tracking/data/repositories/specialized_tracking_repository_impl.dart'
    as _i976;
import 'package:meditrack/features/specialized_tracking/domain/repositories/specialized_tracking_repository.dart'
    as _i36;
import 'package:meditrack/features/specialized_tracking/domain/usecases/tracking_usecases.dart'
    as _i991;
import 'package:meditrack/features/specialized_tracking/presentation/bloc/specialized_tracking_bloc.dart'
    as _i404;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.auth);
    gh.lazySingleton<_i809.FirebaseFunctions>(() => firebaseModule.functions);
    gh.lazySingleton<_i279.ReportingRepository>(
      () => _i98.ReportingRepositoryImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i36.SpecializedTrackingRepository>(
      () => _i976.SpecializedTrackingRepositoryImpl(
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i212.AuthRemoteDataSource>(
      () => _i212.AuthRemoteDataSourceImpl(gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i1038.AuthRepository>(
      () => _i549.AuthRepositoryImpl(gh<_i212.AuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i407.ClinicalRemoteDataSource>(
      () => _i407.ClinicalRemoteDataSourceImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i722.PatientRemoteDataSource>(
      () => _i722.PatientRemoteDataSourceImpl(gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i980.AccountManagementRepository>(
      () => _i246.AccountManagementRepositoryImpl(
        gh<_i974.FirebaseFirestore>(),
        gh<_i809.FirebaseFunctions>(),
      ),
    );
    gh.lazySingleton<_i991.GetFollowUpReminders>(
      () =>
          _i991.GetFollowUpReminders(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.GetPatientReminders>(
      () => _i991.GetPatientReminders(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.AddFollowUpReminder>(
      () => _i991.AddFollowUpReminder(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.CompleteFollowUpReminder>(
      () => _i991.CompleteFollowUpReminder(
        gh<_i36.SpecializedTrackingRepository>(),
      ),
    );
    gh.lazySingleton<_i991.GetPatientReferrals>(
      () => _i991.GetPatientReferrals(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.AddReferral>(
      () => _i991.AddReferral(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.UpdateReferralStatus>(
      () =>
          _i991.UpdateReferralStatus(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.GetHomeVisits>(
      () => _i991.GetHomeVisits(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.GetPatientHomeVisits>(
      () =>
          _i991.GetPatientHomeVisits(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.AddHomeVisit>(
      () => _i991.AddHomeVisit(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.GetMaternalRecords>(
      () => _i991.GetMaternalRecords(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.AddMaternalRecord>(
      () => _i991.AddMaternalRecord(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.UpdateMaternalStatus>(
      () =>
          _i991.UpdateMaternalStatus(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.GetChildGrowthRecords>(
      () =>
          _i991.GetChildGrowthRecords(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.lazySingleton<_i991.AddChildGrowthRecord>(
      () =>
          _i991.AddChildGrowthRecord(gh<_i36.SpecializedTrackingRepository>()),
    );
    gh.factory<_i404.SpecializedTrackingBloc>(
      () => _i404.SpecializedTrackingBloc(
        getFollowUpReminders: gh<_i991.GetFollowUpReminders>(),
        getPatientReminders: gh<_i991.GetPatientReminders>(),
        addFollowUpReminder: gh<_i991.AddFollowUpReminder>(),
        completeFollowUpReminder: gh<_i991.CompleteFollowUpReminder>(),
        getPatientReferrals: gh<_i991.GetPatientReferrals>(),
        addReferral: gh<_i991.AddReferral>(),
        learnUpdateReferralStatus: gh<_i991.UpdateReferralStatus>(),
        getHomeVisits: gh<_i991.GetHomeVisits>(),
        getPatientHomeVisits: gh<_i991.GetPatientHomeVisits>(),
        addHomeVisit: gh<_i991.AddHomeVisit>(),
        getMaternalRecords: gh<_i991.GetMaternalRecords>(),
        addMaternalRecord: gh<_i991.AddMaternalRecord>(),
        updateMaternalStatus: gh<_i991.UpdateMaternalStatus>(),
        getChildGrowthRecords: gh<_i991.GetChildGrowthRecords>(),
        addChildGrowthRecord: gh<_i991.AddChildGrowthRecord>(),
      ),
    );
    gh.lazySingleton<_i342.ClinicalRepository>(
      () => _i77.ClinicalRepositoryImpl(
        gh<_i407.ClinicalRemoteDataSource>(),
        gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i967.LinkPatientCodeUseCase>(
      () => _i967.LinkPatientCodeUseCase(gh<_i1038.AuthRepository>()),
    );
    gh.lazySingleton<_i852.LoginUseCase>(
      () => _i852.LoginUseCase(gh<_i1038.AuthRepository>()),
    );
    gh.lazySingleton<_i468.LogoutUseCase>(
      () => _i468.LogoutUseCase(gh<_i1038.AuthRepository>()),
    );
    gh.lazySingleton<_i931.SendOtpUseCase>(
      () => _i931.SendOtpUseCase(gh<_i1038.AuthRepository>()),
    );
    gh.lazySingleton<_i931.VerifyOtpUseCase>(
      () => _i931.VerifyOtpUseCase(gh<_i1038.AuthRepository>()),
    );
    gh.lazySingleton<_i1050.RegisterUseCase>(
      () => _i1050.RegisterUseCase(gh<_i1038.AuthRepository>()),
    );
    gh.lazySingleton<_i1062.SubmitSurveyUseCase>(
      () => _i1062.SubmitSurveyUseCase(gh<_i279.ReportingRepository>()),
    );
    gh.lazySingleton<_i1062.GetBarangayReportUseCase>(
      () => _i1062.GetBarangayReportUseCase(gh<_i279.ReportingRepository>()),
    );
    gh.lazySingleton<_i485.PatientRepository>(
      () => _i409.PatientRepositoryImpl(gh<_i722.PatientRemoteDataSource>()),
    );
    gh.lazySingleton<_i1054.GetPatientById>(
      () => _i1054.GetPatientById(gh<_i485.PatientRepository>()),
    );
    gh.lazySingleton<_i53.RegisterPatient>(
      () => _i53.RegisterPatient(gh<_i485.PatientRepository>()),
    );
    gh.lazySingleton<_i1005.SearchPatients>(
      () => _i1005.SearchPatients(gh<_i485.PatientRepository>()),
    );
    gh.lazySingleton<_i287.CreateStaffAccountUseCase>(
      () => _i287.CreateStaffAccountUseCase(
        gh<_i980.AccountManagementRepository>(),
      ),
    );
    gh.lazySingleton<_i287.DisableStaffAccountUseCase>(
      () => _i287.DisableStaffAccountUseCase(
        gh<_i980.AccountManagementRepository>(),
      ),
    );
    gh.lazySingleton<_i287.EnableStaffAccountUseCase>(
      () => _i287.EnableStaffAccountUseCase(
        gh<_i980.AccountManagementRepository>(),
      ),
    );
    gh.lazySingleton<_i287.ResetStaffPasswordUseCase>(
      () => _i287.ResetStaffPasswordUseCase(
        gh<_i980.AccountManagementRepository>(),
      ),
    );
    gh.lazySingleton<_i287.GetStaffMembersUseCase>(
      () =>
          _i287.GetStaffMembersUseCase(gh<_i980.AccountManagementRepository>()),
    );
    gh.lazySingleton<_i249.AddAllergy>(
      () => _i249.AddAllergy(gh<_i342.ClinicalRepository>()),
    );
    gh.lazySingleton<_i983.AddConsultation>(
      () => _i983.AddConsultation(gh<_i342.ClinicalRepository>()),
    );
    gh.lazySingleton<_i333.AddImmunization>(
      () => _i333.AddImmunization(gh<_i342.ClinicalRepository>()),
    );
    gh.lazySingleton<_i659.AddMedication>(
      () => _i659.AddMedication(gh<_i342.ClinicalRepository>()),
    );
    gh.factory<_i274.ReportingBloc>(
      () => _i274.ReportingBloc(
        submitSurveyUseCase: gh<_i1062.SubmitSurveyUseCase>(),
        getBarangayReportUseCase: gh<_i1062.GetBarangayReportUseCase>(),
      ),
    );
    gh.factory<_i17.AuthBloc>(
      () => _i17.AuthBloc(
        authRepository: gh<_i1038.AuthRepository>(),
        loginUseCase: gh<_i852.LoginUseCase>(),
        registerUseCase: gh<_i1050.RegisterUseCase>(),
        logoutUseCase: gh<_i468.LogoutUseCase>(),
        sendOtpUseCase: gh<_i931.SendOtpUseCase>(),
        verifyOtpUseCase: gh<_i931.VerifyOtpUseCase>(),
        linkPatientCodeUseCase: gh<_i967.LinkPatientCodeUseCase>(),
      ),
    );
    gh.factory<_i804.PatientBloc>(
      () => _i804.PatientBloc(
        searchPatients: gh<_i1005.SearchPatients>(),
        registerPatient: gh<_i53.RegisterPatient>(),
        getPatientById: gh<_i1054.GetPatientById>(),
      ),
    );
    gh.factory<_i431.AccountManagementBloc>(
      () => _i431.AccountManagementBloc(
        createStaffAccount: gh<_i287.CreateStaffAccountUseCase>(),
        disableStaffAccount: gh<_i287.DisableStaffAccountUseCase>(),
        enableStaffAccount: gh<_i287.EnableStaffAccountUseCase>(),
        resetStaffPassword: gh<_i287.ResetStaffPasswordUseCase>(),
        getStaffMembers: gh<_i287.GetStaffMembersUseCase>(),
      ),
    );
    gh.factory<_i116.ClinicalBloc>(
      () => _i116.ClinicalBloc(
        repository: gh<_i342.ClinicalRepository>(),
        addConsultation: gh<_i983.AddConsultation>(),
        addMedication: gh<_i659.AddMedication>(),
        addAllergy: gh<_i249.AddAllergy>(),
        addImmunization: gh<_i333.AddImmunization>(),
      ),
    );
    return this;
  }
}

class _$FirebaseModule extends _i936.FirebaseModule {}
