part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => <Object?>[];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final AppUser user;
  const Authenticated(this.user);

  @override
  List<Object?> get props => <Object?>[user];
}

class Unauthenticated extends AuthState {}

class OtpSent extends AuthState {
  final String verificationId;
  const OtpSent(this.verificationId);
  @override
  List<Object?> get props => <Object?>[verificationId];
}

class AwaitingPatientCode extends AuthState {
  final String uid;
  const AwaitingPatientCode(this.uid);
  @override
  List<Object?> get props => <Object?>[uid];
}

class AuthRegistrationSuccess extends AuthState {}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}
