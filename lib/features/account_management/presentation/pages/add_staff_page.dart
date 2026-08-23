import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../bloc/account_management_bloc.dart';
import '../bloc/account_management_event.dart';
import '../bloc/account_management_state.dart';

class AddStaffPage extends StatefulWidget {
  final String barangayId;

  const AddStaffPage({super.key, required this.barangayId});

  @override
  State<AddStaffPage> createState() => _AddStaffPageState();
}

class _AddStaffPageState extends State<AddStaffPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  UserRole _selectedRole = UserRole.bhw;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Staff Member')),
      body: BlocListener<AccountManagementBloc, AccountManagementState>(
        listener: (BuildContext context, AccountManagementState state) {
          if (state is AccountActionSuccess) {
            Navigator.pop(context);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: <Widget>[
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email Address'),
                  keyboardType: TextInputType.emailAddress,
                  validator: (String? value) =>
                      value != null && value.contains('@') ? null : 'Invalid email',
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Full Name'),
                  validator: (String? value) =>
                      value != null && value.isNotEmpty ? null : 'Required',
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<UserRole>(
                  initialValue: _selectedRole,
                  decoration: const InputDecoration(labelText: 'Role'),
                  items: UserRole.values
                      .map((UserRole role) => DropdownMenuItem<UserRole>(
                            value: role,
                            child: Text(role.name.toUpperCase()),
                          ))
                      .toList(),
                  onChanged: (UserRole? value) {
                    if (value != null) setState(() => _selectedRole = value);
                  },
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      context.read<AccountManagementBloc>().add(
                            CreateStaffAccountSubmitted(
                              email: _emailController.text.trim(),
                              displayName: _nameController.text.trim(),
                              role: _selectedRole,
                              barangayId: widget.barangayId,
                            ),
                          );
                    }
                  },
                  child: const Text('CREATE ACCOUNT'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
