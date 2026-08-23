part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class AuthCheckRequested extends AuthEvent {}

class LoginSubmitted extends AuthEvent {
  final String email;
  final String password;

  const LoginSubmitted({required this.email, required this.password});

  @override
  List<Object?> get props => <Object?>[email, password];
}

class RegisterSubmitted extends AuthEvent {
  final String email;
  final String password;

  const RegisterSubmitted({required this.email, required this.password});

  @override
  List<Object?> get props => <Object?>[email, password];
}

class LogoutPressed extends AuthEvent {}

class SendOtpRequested extends AuthEvent {
  final String phoneNumber;
  const SendOtpRequested(this.phoneNumber);
  @override
  List<Object?> get props => <Object?>[phoneNumber];
}

class VerifyOtpRequested extends AuthEvent {
  final String verificationId;
  final String smsCode;
  const VerifyOtpRequested({required this.verificationId, required this.smsCode});
  @override
  List<Object?> get props => <Object?>[verificationId, smsCode];
}

class LinkPatientCodeRequested extends AuthEvent {
  final String patientCode;
  const LinkPatientCodeRequested(this.patientCode);
  @override
  List<Object?> get props => <Object?>[patientCode];
}
