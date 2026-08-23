import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../bloc/clinical_bloc.dart';
import '../../domain/entities/immunization.dart';

class AddImmunizationPage extends StatefulWidget {
  final String patientId;

  const AddImmunizationPage({super.key, required this.patientId});

  @override
  State<AddImmunizationPage> createState() => _AddImmunizationPageState();
}

class _AddImmunizationPageState extends State<AddImmunizationPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _vaccineController = TextEditingController();
  final TextEditingController _doseController = TextEditingController(text: '1');
  final TextEditingController _batchController = TextEditingController();
  DateTime _dateAdministered = DateTime.now();

  @override
  void dispose() {
    _vaccineController.dispose();
    _doseController.dispose();
    _batchController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final Immunization immunization = Immunization(
        id: '',
        patientId: widget.patientId,
        vaccineName: _vaccineController.text.trim(),
        doseNumber: int.tryParse(_doseController.text) ?? 1,
        dateAdministered: _dateAdministered,
        administeredBy: FirebaseAuth.instance.currentUser?.uid ?? 'unknown',
        batchNumber: _batchController.text.trim(),
        barangay: '', // Populated by repository
      );

      context.read<ClinicalBloc>().add(AddImmunizationEvent(immunization));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Immunization')),
      body: BlocListener<ClinicalBloc, ClinicalState>(
        listener: (BuildContext context, ClinicalState state) {
          if (state is ClinicalActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.pop(context);
          } else if (state is ClinicalError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                TextFormField(
                  controller: _vaccineController,
                  decoration: const InputDecoration(labelText: 'Vaccine Name *', border: OutlineInputBorder()),
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _doseController,
                  decoration: const InputDecoration(labelText: 'Dose Number *', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: const Text('Date Administered'),
                  subtitle: Text('${_dateAdministered.toLocal()}'.split(' ')[0]),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: _dateAdministered,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) setState(() => _dateAdministered = picked);
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _batchController,
                  decoration: const InputDecoration(labelText: 'Batch Number', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Save Immunization'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
