import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/phone_auth_usecases.dart';
import '../../domain/usecases/link_patient_code_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final LogoutUseCase logoutUseCase;
  final SendOtpUseCase sendOtpUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final LinkPatientCodeUseCase linkPatientCodeUseCase;

  AuthBloc({
    required this.authRepository,
    required this.loginUseCase,
    required this.registerUseCase,
    required this.logoutUseCase,
    required this.sendOtpUseCase,
    required this.verifyOtpUseCase,
    required this.linkPatientCodeUseCase,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<LoginSubmitted>(_onLoginSubmitted);
    on<RegisterSubmitted>(_onRegisterSubmitted);
    on<LogoutPressed>(_onLogoutPressed);
    on<SendOtpRequested>(_onSendOtpRequested);
    on<VerifyOtpRequested>(_onVerifyOtpRequested);
    on<LinkPatientCodeRequested>(_onLinkPatientCodeRequested);
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    final Either<Failure, AppUser> result = await authRepository.getCurrentUser();
    result.fold(
      (Failure failure) => emit(Unauthenticated()),
      (AppUser user) {
        if (user.role == UserRole.patient && user.barangay.isEmpty) {
          emit(AwaitingPatientCode(user.uid));
        } else {
          emit(Authenticated(user));
        }
      },
    );
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final Either<Failure, AppUser> result = await loginUseCase(
      LoginParams(email: event.email, password: event.password),
    );
    result.fold(
      (Failure failure) => emit(AuthError(failure.message)),
      (AppUser user) => emit(Authenticated(user)),
    );
  }

  Future<void> _onRegisterSubmitted(
    RegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final Either<Failure, AppUser> result = await registerUseCase(
      RegisterParams(email: event.email, password: event.password),
    );
    result.fold(
      (Failure failure) => emit(AuthError(failure.message)),
      (AppUser user) => emit(AuthRegistrationSuccess()),
    );
  }

  Future<void> _onSendOtpRequested(
    SendOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final Either<Failure, Unit> result = await sendOtpUseCase(event.phoneNumber);
    result.fold(
      (Failure failure) => emit(AuthError(failure.message)),
      (Unit _) => emit(const OtpSent('dummy_verification_id_for_prototype')),
    );
  }

  Future<void> _onVerifyOtpRequested(
    VerifyOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final Either<Failure, AppUser> result = await verifyOtpUseCase(event.verificationId, event.smsCode);
    result.fold(
      (Failure failure) => emit(AuthError(failure.message)),
      (AppUser user) {
        if (user.role == UserRole.patient && user.barangay.isEmpty) {
          emit(AwaitingPatientCode(user.uid));
        } else {
          emit(Authenticated(user));
        }
      },
    );
  }

  Future<void> _onLinkPatientCodeRequested(
    LinkPatientCodeRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    final Either<Failure, Unit> result = await linkPatientCodeUseCase(event.patientCode);
    result.fold(
      (Failure failure) => emit(AuthError(failure.message)),
      (Unit _) async {
        // After linking, we need to refresh the user to get the new barangayId claim
        final Either<Failure, AppUser> userResult = await authRepository.getCurrentUser();
        userResult.fold(
          (Failure f) => emit(AuthError(f.message)),
          (AppUser user) => emit(Authenticated(user)),
        );
      },
    );
  }

  Future<void> _onLogoutPressed(
    LogoutPressed event,
    Emitter<AuthState> emit,
  ) async {
    await logoutUseCase();
    emit(Unauthenticated());
  }
}
