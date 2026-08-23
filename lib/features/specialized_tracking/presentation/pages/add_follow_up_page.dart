import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/specialized_tracking_bloc.dart';
import '../../domain/entities/follow_up_reminder.dart';

class AddFollowUpPage extends StatefulWidget {
  final String patientId;

  const AddFollowUpPage({super.key, required this.patientId});

  @override
  State<AddFollowUpPage> createState() => _AddFollowUpPageState();
}

class _AddFollowUpPageState extends State<AddFollowUpPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _descriptionController = TextEditingController();
  DateTime _dueDate = DateTime.now().add(const Duration(days: 7));

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final FollowUpReminder reminder = FollowUpReminder(
        id: '',
        patientId: widget.patientId,
        barangay: '', // Repository will populate this
        dueDate: _dueDate,
        taskDescription: _descriptionController.text.trim(),
        isCompleted: false,
      );

      context.read<SpecializedTrackingBloc>().add(AddFollowUpEvent(reminder));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Schedule Follow-up')),
      body: BlocListener<SpecializedTrackingBloc, SpecializedTrackingState>(
        listener: (BuildContext context, SpecializedTrackingState state) {
          if (state is SpecializedTrackingActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.pop(context);
          } else if (state is SpecializedTrackingError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Task / Reason for Follow-up *',
                    border: OutlineInputBorder(),
                    hintText: 'e.g. Blood pressure re-check, Immunization',
                  ),
                  maxLines: 2,
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: const Text('Due Date'),
                  subtitle: Text(DateFormat('MMMM dd, yyyy').format(_dueDate)),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: _dueDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null) setState(() => _dueDate = picked);
                  },
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Set Reminder'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
