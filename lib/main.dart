import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection.dart';
import 'features/account_management/presentation/bloc/account_management_bloc.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/domain/entities/app_user.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/patient_code_page.dart';
import 'features/clinical_core/presentation/bloc/clinical_bloc.dart';
import 'features/patient_management/presentation/bloc/patient_bloc.dart';
import 'features/patient_management/presentation/pages/patient_search_page.dart';
import 'features/patient_management/presentation/pages/patient_dashboard_page.dart';
import 'features/account_management/presentation/pages/staff_management_page.dart';
import 'features/reporting/presentation/bloc/reporting_bloc.dart';
import 'features/specialized_tracking/presentation/bloc/specialized_tracking_bloc.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Enable Firestore offline persistence
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );

  configureDependencies();
  
  runApp(const MeditrackApp());
}

class MeditrackApp extends StatelessWidget {
  const MeditrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<AuthBloc>(
          create: (BuildContext context) => getIt<AuthBloc>()..add(AuthCheckRequested()),
        ),
        BlocProvider<PatientBloc>(
          create: (BuildContext context) => getIt<PatientBloc>(),
        ),
        BlocProvider<ClinicalBloc>(
          create: (BuildContext context) => getIt<ClinicalBloc>(),
        ),
        BlocProvider<SpecializedTrackingBloc>(
          create: (BuildContext context) => getIt<SpecializedTrackingBloc>(),
        ),
        BlocProvider<ReportingBloc>(
          create: (BuildContext context) => getIt<ReportingBloc>(),
        ),
        BlocProvider<AccountManagementBloc>(
          create: (BuildContext context) => getIt<AccountManagementBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'MediTrack BHIS',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF00695C),
            primary: const Color(0xFF00695C),
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            backgroundColor: Color(0xFF00695C),
            foregroundColor: Colors.white,
          ),
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (BuildContext context, AuthState state) {
            if (state is Authenticated) {
              // Role-based routing logic
              switch (state.user.role) {
                case UserRole.admin:
                  return StaffManagementPage(barangayId: state.user.barangay);
                case UserRole.nurse:
                case UserRole.bhw:
                  return const PatientSearchPage();
                case UserRole.patient:
                  return const PatientDashboardPage();
              }
            }
            if (state is AwaitingPatientCode) {
              return const PatientCodePage();
            }
            if (state is Unauthenticated || state is AuthError) {
              return const LoginPage();
            }
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}
