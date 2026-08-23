import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../reporting/presentation/pages/survey_page.dart';
import '../bloc/clinical_bloc.dart';
import '../../domain/entities/consultation.dart';
import '../../domain/entities/vitals.dart';

class AddConsultationPage extends StatefulWidget {
  final String patientId;

  const AddConsultationPage({super.key, required this.patientId});

  @override
  State<AddConsultationPage> createState() => _AddConsultationPageState();
}

class _AddConsultationPageState extends State<AddConsultationPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  // Vitals Controllers
  final TextEditingController _tempController = TextEditingController();
  final TextEditingController _bpController = TextEditingController();
  final TextEditingController _hrController = TextEditingController();
  final TextEditingController _rrController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  
  // Clinical Controllers
  final TextEditingController _complaintController = TextEditingController();
  final TextEditingController _hpiController = TextEditingController();
  final TextEditingController _peController = TextEditingController();
  final TextEditingController _diagnosisController = TextEditingController();
  final TextEditingController _planController = TextEditingController();

  @override
  void dispose() {
    _tempController.dispose();
    _bpController.dispose();
    _hrController.dispose();
    _rrController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _complaintController.dispose();
    _hpiController.dispose();
    _peController.dispose();
    _diagnosisController.dispose();
    _planController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final Vitals vitals = Vitals(
        temperature: double.tryParse(_tempController.text),
        bloodPressure: _bpController.text,
        pulseRate: int.tryParse(_hrController.text),
        respiratoryRate: int.tryParse(_rrController.text),
        weight: double.tryParse(_weightController.text),
        height: double.tryParse(_heightController.text),
      );

      final Consultation consultation = Consultation(
        id: '', 
        patientId: widget.patientId,
        date: DateTime.now(),
        chiefComplaint: _complaintController.text.trim(),
        historyOfPresentIllness: _hpiController.text.trim(),
        vitals: vitals,
        physicalExamination: _peController.text.trim(),
        diagnosis: _diagnosisController.text.trim(),
        plan: _planController.text.trim(),
        createdBy: FirebaseAuth.instance.currentUser?.uid ?? 'unknown',
        barangay: '', // Populated by repository
      );

      context.read<ClinicalBloc>().add(AddConsultationEvent(consultation));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Consultation')),
      body: BlocListener<ClinicalBloc, ClinicalState>(
        listener: (BuildContext context, ClinicalState state) {
          if (state is ClinicalActionSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
            
            final AuthState authState = context.read<AuthBloc>().state;
            String barangay = '';
            if (authState is Authenticated) {
              barangay = authState.user.barangay;
            }

            Navigator.pushReplacement(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => SurveyPage(barangay: barangay),
              ),
            );
          } else if (state is ClinicalError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildSectionHeader('Vital Signs'),
                Row(
                  children: <Widget>[
                    Expanded(child: _buildTextField(_tempController, 'Temp (°C)', keyboardType: TextInputType.number)),
                    const SizedBox(width: 8),
                    Expanded(child: _buildTextField(_bpController, 'BP (mmHg)', hint: '120/80')),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Expanded(child: _buildTextField(_hrController, 'Heart Rate', keyboardType: TextInputType.number)),
                    const SizedBox(width: 8),
                    Expanded(child: _buildTextField(_rrController, 'Resp Rate', keyboardType: TextInputType.number)),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Expanded(child: _buildTextField(_weightController, 'Weight (kg)', keyboardType: TextInputType.number)),
                    const SizedBox(width: 8),
                    Expanded(child: _buildTextField(_heightController, 'Height (cm)', keyboardType: TextInputType.number)),
                  ],
                ),
                const SizedBox(height: 24),
                _buildSectionHeader('Clinical Notes'),
                _buildTextField(_complaintController, 'Chief Complaint *', maxLines: 2, required: true),
                _buildTextField(_hpiController, 'History of Present Illness', maxLines: 3),
                _buildTextField(_peController, 'Physical Examination', maxLines: 3),
                _buildTextField(_diagnosisController, 'Assessment / Diagnosis *', maxLines: 2, required: true),
                _buildTextField(_planController, 'Plan / Management *', maxLines: 3, required: true),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Save Consultation'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF00695C))),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, {int maxLines = 1, TextInputType? keyboardType, String? hint, bool required = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
          alignLabelWithHint: true,
        ),
        validator: required ? (String? value) => (value == null || value.isEmpty) ? 'Required' : null : null,
      ),
    );
  }
}
