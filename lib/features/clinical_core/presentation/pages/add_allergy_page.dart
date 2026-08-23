import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/clinical_bloc.dart';
import '../../domain/entities/allergy.dart';

class AddAllergyPage extends StatefulWidget {
  final String patientId;

  const AddAllergyPage({super.key, required this.patientId});

  @override
  State<AddAllergyPage> createState() => _AddAllergyPageState();
}

class _AddAllergyPageState extends State<AddAllergyPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _allergenController = TextEditingController();
  final TextEditingController _reactionController = TextEditingController();
  String _severity = 'Mild';

  @override
  void dispose() {
    _allergenController.dispose();
    _reactionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final Allergy allergy = Allergy(
        id: '',
        patientId: widget.patientId,
        allergen: _allergenController.text.trim(),
        reaction: _reactionController.text.trim(),
        severity: _severity,
        barangay: '', // Populated by repository
      );

      context.read<ClinicalBloc>().add(AddAllergyEvent(allergy));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Allergy')),
      body: BlocListener<ClinicalBloc, ClinicalState>(
        listener: (BuildContext context, ClinicalState state) {
          if (state is ClinicalActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            Navigator.pop(context);
          } else if (state is ClinicalError) {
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
                  controller: _allergenController,
                  decoration: const InputDecoration(labelText: 'Allergen *', border: OutlineInputBorder()),
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _reactionController,
                  decoration: const InputDecoration(labelText: 'Reaction *', border: OutlineInputBorder()),
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _severity,
                  decoration: const InputDecoration(labelText: 'Severity', border: OutlineInputBorder()),
                  items: <String>['Mild', 'Moderate', 'Severe']
                      .map((String s) => DropdownMenuItem<String>(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (String? val) => setState(() => _severity = val!),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Save Allergy'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
