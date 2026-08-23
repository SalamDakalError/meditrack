import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/staff_member.dart';
import '../bloc/account_management_bloc.dart';
import '../bloc/account_management_event.dart';
import '../bloc/account_management_state.dart';
import 'add_staff_page.dart';

class StaffManagementPage extends StatefulWidget {
  final String barangayId;

  const StaffManagementPage({super.key, required this.barangayId});

  @override
  State<StaffManagementPage> createState() => _StaffManagementPageState();
}

class _StaffManagementPageState extends State<StaffManagementPage> {
  @override
  void initState() {
    super.initState();
    context.read<AccountManagementBloc>().add(LoadStaffMembers(widget.barangayId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Management'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => AddStaffPage(barangayId: widget.barangayId),
              ),
            ),
          ),
        ],
      ),
      body: BlocConsumer<AccountManagementBloc, AccountManagementState>(
        listener: (BuildContext context, AccountManagementState state) {
          if (state is AccountActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
          } else if (state is AccountManagementError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        builder: (BuildContext context, AccountManagementState state) {
          if (state is AccountManagementLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StaffMembersLoaded) {
            if (state.members.isEmpty) {
              return const Center(child: Text('No staff members found for this barangay.'));
            }
            return ListView.separated(
              itemCount: state.members.length,
              separatorBuilder: (BuildContext context, int index) => const Divider(),
              itemBuilder: (BuildContext context, int index) {
                final StaffMember member = state.members[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _getRoleColor(member.role),
                    child: Text(
                      member.role.name[0].toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(member.displayName),
                  subtitle: Text('${member.email}\nRole: ${member.role.name.toUpperCase()}'),
                  isThreeLine: true,
                  trailing: Switch(
                    value: member.isActive,
                    onChanged: (bool value) {
                      context.read<AccountManagementBloc>().add(
                            ToggleStaffAccountStatus(
                              uid: member.uid,
                              currentlyActive: member.isActive,
                            ),
                          );
                    },
                  ),
                  onLongPress: () => _showResetPasswordDialog(context, member.email),
                );
              },
            );
          }
          return const Center(child: Text('Load staff members to begin.'));
        },
      ),
    );
  }

  Color _getRoleColor(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return Colors.red[700]!;
      case UserRole.nurse:
        return Colors.blue[700]!;
      case UserRole.bhw:
        return Colors.green[700]!;
      case UserRole.patient:
        return Colors.orange[700]!;
    }
  }

  void _showResetPasswordDialog(BuildContext context, String email) {
    showDialog<void>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Reset Password'),
        content: Text('Send a password reset email to $email?'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () {
              context.read<AccountManagementBloc>().add(ResetPasswordRequested(email));
              Navigator.pop(context);
            },
            child: const Text('SEND EMAIL'),
          ),
        ],
      ),
    );
  }
}
