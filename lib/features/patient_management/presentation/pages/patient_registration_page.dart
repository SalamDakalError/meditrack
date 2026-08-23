import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/patient.dart';
import '../bloc/patient_bloc.dart';

class PatientRegistrationPage extends StatefulWidget {
  const PatientRegistrationPage({super.key});

  @override
  State<PatientRegistrationPage> createState() => _PatientRegistrationPageState();
}

class _PatientRegistrationPageState extends State<PatientRegistrationPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _middleNameController = TextEditingController();
  final TextEditingController _contactNumberController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _barangayController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _provinceController = TextEditingController();
  final TextEditingController _philHealthIdController = TextEditingController();
  
  DateTime? _selectedBirthDate;
  String _selectedGender = 'Male';

  @override
  void initState() {
    super.initState();
    final AuthState authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      _barangayController.text = authState.user.barangay;
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _middleNameController.dispose();
    _contactNumberController.dispose();
    _addressController.dispose();
    _barangayController.dispose();
    _cityController.dispose();
    _provinceController.dispose();
    _philHealthIdController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 20)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedBirthDate) {
      setState(() {
        _selectedBirthDate = picked;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _selectedBirthDate != null) {
      final AuthState authState = context.read<AuthBloc>().state;
      String userBarangay = _barangayController.text.trim();

      if (authState is Authenticated) {
        userBarangay = authState.user.barangay;
      }

      final Patient patient = Patient(
        id: '', // Firestore will generate this
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        middleName: _middleNameController.text.trim(),
        birthDate: _selectedBirthDate!,
        gender: _selectedGender,
        contactNumber: _contactNumberController.text.trim(),
        address: _addressController.text.trim(),
        barangay: userBarangay,
        city: _cityController.text.trim(),
        province: _provinceController.text.trim(),
        philHealthId: _philHealthIdController.text.trim(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      context.read<PatientBloc>().add(RegisterPatientEvent(patient));
    } else if (_selectedBirthDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a birth date')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register New Patient'),
      ),
      body: BlocListener<PatientBloc, PatientState>(
        listener: (BuildContext context, PatientState state) {
          if (state is PatientActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            Navigator.pop(context);
          } else if (state is PatientError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.red),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TextFormField(
                  controller: _lastNameController,
                  decoration: const InputDecoration(labelText: 'Last Name *'),
                  validator: (String? value) =>
                      (value == null || value.isEmpty) ? 'Required' : null,
                ),
                TextFormField(
                  controller: _firstNameController,
                  decoration: const InputDecoration(labelText: 'First Name *'),
                  validator: (String? value) =>
                      (value == null || value.isEmpty) ? 'Required' : null,
                ),
                TextFormField(
                  controller: _middleNameController,
                  decoration: const InputDecoration(labelText: 'Middle Name'),
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: Text(_selectedBirthDate == null
                      ? 'Select Birth Date *'
                      : 'Birth Date: ${DateFormat('yyyy-MM-dd').format(_selectedBirthDate!)}'),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () => _selectDate(context),
                  shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(4)),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedGender,
                  decoration: const InputDecoration(labelText: 'Gender'),
                  items: <String>['Male', 'Female', 'Other']
                      .map((String label) => DropdownMenuItem<String>(
                            value: label,
                            child: Text(label),
                          ))
                      .toList(),
                  onChanged: (String? value) {
                    setState(() {
                      _selectedGender = value!;
                    });
                  },
                ),
                TextFormField(
                  controller: _contactNumberController,
                  decoration: const InputDecoration(labelText: 'Contact Number'),
                  keyboardType: TextInputType.phone,
                ),
                TextFormField(
                  controller: _philHealthIdController,
                  decoration: const InputDecoration(labelText: 'PhilHealth ID'),
                ),
                const Divider(height: 32),
                const Text('Address Information',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(labelText: 'Street/House No.'),
                ),
                TextFormField(
                  controller: _barangayController,
                  decoration: const InputDecoration(
                    labelText: 'Barangay *',
                    hintText: 'Enter barangay name',
                  ),
                  enabled: true, // Changed to true so users can type if auto-fill fails
                  validator: (String? value) =>
                      (value == null || value.trim().isEmpty) ? 'Required' : null,
                ),
                TextFormField(
                  controller: _cityController,
                  decoration: const InputDecoration(labelText: 'City/Municipality *'),
                  validator: (String? value) =>
                      (value == null || value.isEmpty) ? 'Required' : null,
                ),
                TextFormField(
                  controller: _provinceController,
                  decoration: const InputDecoration(labelText: 'Province *'),
                  validator: (String? value) =>
                      (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text('Register Patient'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
