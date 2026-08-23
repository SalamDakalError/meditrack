import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/staff_member.dart';
import '../../domain/usecases/account_management_usecases.dart';
import 'account_management_event.dart';
import 'account_management_state.dart';

@injectable
class AccountManagementBloc extends Bloc<AccountManagementEvent, AccountManagementState> {
  final CreateStaffAccountUseCase createStaffAccount;
  final DisableStaffAccountUseCase disableStaffAccount;
  final EnableStaffAccountUseCase enableStaffAccount;
  final ResetStaffPasswordUseCase resetStaffPassword;
  final GetStaffMembersUseCase getStaffMembers;

  StreamSubscription<Either<Failure, List<StaffMember>>>? _staffSubscription;

  AccountManagementBloc({
    required this.createStaffAccount,
    required this.disableStaffAccount,
    required this.enableStaffAccount,
    required this.resetStaffPassword,
    required this.getStaffMembers,
  }) : super(AccountManagementInitial()) {
    on<LoadStaffMembers>(_onLoadStaffMembers);
    on<CreateStaffAccountSubmitted>(_onCreateStaffAccount);
    on<ToggleStaffAccountStatus>(_onToggleStatus);
    on<ResetPasswordRequested>(_onResetPassword);
  }

  Future<void> _onLoadStaffMembers(
    LoadStaffMembers event,
    Emitter<AccountManagementState> emit,
  ) async {
    emit(AccountManagementLoading());
    await _staffSubscription?.cancel();
    _staffSubscription = getStaffMembers(event.barangayId).listen(
      (Either<Failure, List<StaffMember>> result) {
        result.fold(
          (Failure failure) => addError(failure),
          (List<StaffMember> members) => emit(StaffMembersLoaded(members)),
        );
      },
    );
  }

  Future<void> _onCreateStaffAccount(
    CreateStaffAccountSubmitted event,
    Emitter<AccountManagementState> emit,
  ) async {
    emit(AccountManagementLoading());
    final Either<Failure, Unit> result = await createStaffAccount(
      email: event.email,
      displayName: event.displayName,
      role: event.role,
      barangayId: event.barangayId,
    );
    result.fold(
      (Failure failure) => emit(AccountManagementError(failure.message)),
      (_) => emit(const AccountActionSuccess('Staff account created successfully')),
    );
  }

  Future<void> _onToggleStatus(
    ToggleStaffAccountStatus event,
    Emitter<AccountManagementState> emit,
  ) async {
    final Either<Failure, Unit> result = event.currentlyActive
        ? await disableStaffAccount(event.uid)
        : await enableStaffAccount(event.uid);
    
    result.fold(
      (Failure failure) => emit(AccountManagementError(failure.message)),
      (_) => emit(AccountActionSuccess(
          event.currentlyActive ? 'Account disabled' : 'Account enabled')),
    );
  }

  Future<void> _onResetPassword(
    ResetPasswordRequested event,
    Emitter<AccountManagementState> emit,
  ) async {
    final Either<Failure, Unit> result = await resetStaffPassword(event.email);
    result.fold(
      (Failure failure) => emit(AccountManagementError(failure.message)),
      (_) => emit(const AccountActionSuccess('Password reset email sent')),
    );
  }

  @override
  Future<void> close() {
    _staffSubscription?.cancel();
    return super.close();
  }
}
