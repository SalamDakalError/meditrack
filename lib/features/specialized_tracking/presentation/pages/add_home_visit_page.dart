import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/specialized_tracking_bloc.dart';
import '../../domain/entities/home_visit.dart';

class AddHomeVisitPage extends StatefulWidget {
  final String patientId;

  const AddHomeVisitPage({super.key, required this.patientId});

  @override
  State<AddHomeVisitPage> createState() => _AddHomeVisitPageState();
}

class _AddHomeVisitPageState extends State<AddHomeVisitPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _healthConcernController = TextEditingController();
  final TextEditingController _interventionController = TextEditingController();
  final TextEditingController _nextActionController = TextEditingController();
  PatientCategory _category = PatientCategory.highRisk;
  DateTime _visitDate = DateTime.now();

  @override
  void dispose() {
    _healthConcernController.dispose();
    _interventionController.dispose();
    _nextActionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final AuthState authState = context.read<AuthBloc>().state;
      if (authState is! Authenticated) return;

      final HomeVisit visit = HomeVisit(
        id: '',
        patientId: widget.patientId,
        staffId: authState.user.uid,
        barangay: authState.user.barangay,
        date: _visitDate,
        healthConcern: _healthConcernController.text.trim(),
        intervention: _interventionController.text.trim(),
        nextAction: _nextActionController.text.trim(),
        patientCategory: _category,
      );

      context.read<SpecializedTrackingBloc>().add(AddHomeVisitEvent(visit));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Record Home Visit')),
      body: BlocListener<SpecializedTrackingBloc, SpecializedTrackingState>(
        listener: (BuildContext context, SpecializedTrackingState state) {
          if (state is SpecializedTrackingActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.pop(context);
          } else if (state is SpecializedTrackingError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                ListTile(
                  title: const Text('Visit Date'),
                  subtitle: Text('${_visitDate.toLocal()}'.split(' ')[0]),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: _visitDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) setState(() => _visitDate = picked);
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<PatientCategory>(
                  initialValue: _category,
                  decoration: const InputDecoration(labelText: 'Patient Category *', border: OutlineInputBorder()),
                  items: PatientCategory.values
                      .map((PatientCategory c) => DropdownMenuItem<PatientCategory>(value: c, child: Text(c.name.toUpperCase())))
                      .toList(),
                  onChanged: (PatientCategory? val) => setState(() => _category = val!),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _healthConcernController,
                  decoration: const InputDecoration(labelText: 'Health Concern *', border: OutlineInputBorder()),
                  maxLines: 2,
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _interventionController,
                  decoration: const InputDecoration(labelText: 'Intervention / Actions Taken *', border: OutlineInputBorder()),
                  maxLines: 3,
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nextActionController,
                  decoration: const InputDecoration(labelText: 'Next Action / Follow-up Plan *', border: OutlineInputBorder()),
                  maxLines: 2,
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Save Home Visit Record'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
