import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/app_user.dart';

abstract class AccountManagementEvent extends Equatable {
  const AccountManagementEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class LoadStaffMembers extends AccountManagementEvent {
  final String barangayId;
  const LoadStaffMembers(this.barangayId);

  @override
  List<Object?> get props => <Object?>[barangayId];
}

class CreateStaffAccountSubmitted extends AccountManagementEvent {
  final String email;
  final String displayName;
  final UserRole role;
  final String barangayId;

  const CreateStaffAccountSubmitted({
    required this.email,
    required this.displayName,
    required this.role,
    required this.barangayId,
  });

  @override
  List<Object?> get props => <Object?>[email, displayName, role, barangayId];
}

class ToggleStaffAccountStatus extends AccountManagementEvent {
  final String uid;
  final bool currentlyActive;

  const ToggleStaffAccountStatus({required this.uid, required this.currentlyActive});

  @override
  List<Object?> get props => <Object?>[uid, currentlyActive];
}

class ResetPasswordRequested extends AccountManagementEvent {
  final String email;
  const ResetPasswordRequested(this.email);

  @override
  List<Object?> get props => <Object?>[email];
}
