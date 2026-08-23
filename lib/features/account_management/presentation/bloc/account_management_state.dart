import 'package:equatable/equatable.dart';
import '../../domain/entities/staff_member.dart';

abstract class AccountManagementState extends Equatable {
  const AccountManagementState();

  @override
  List<Object?> get props => <Object?>[];
}

class AccountManagementInitial extends AccountManagementState {}

class AccountManagementLoading extends AccountManagementState {}

class StaffMembersLoaded extends AccountManagementState {
  final List<StaffMember> members;
  const StaffMembersLoaded(this.members);

  @override
  List<Object?> get props => <Object?>[members];
}

class AccountActionSuccess extends AccountManagementState {
  final String message;
  const AccountActionSuccess(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}

class AccountManagementError extends AccountManagementState {
  final String message;
  const AccountManagementError(this.message);

  @override
  List<Object?> get props => <Object?>[message];
}
