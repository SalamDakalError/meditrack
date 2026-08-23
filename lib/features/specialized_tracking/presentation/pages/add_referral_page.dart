import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/specialized_tracking_bloc.dart';
import '../../domain/entities/referral.dart';

class AddReferralPage extends StatefulWidget {
  final String patientId;

  const AddReferralPage({super.key, required this.patientId});

  @override
  State<AddReferralPage> createState() => _AddReferralPageState();
}

class _AddReferralPageState extends State<AddReferralPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _reasonController = TextEditingController();
  final TextEditingController _facilityController = TextEditingController();
  DateTime _referralDate = DateTime.now();

  @override
  void dispose() {
    _reasonController.dispose();
    _facilityController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final Referral referral = Referral(
        id: '',
        patientId: widget.patientId,
        barangay: '', // Repository will populate this
        reasonForReferral: _reasonController.text.trim(),
        facility: _facilityController.text.trim(),
        date: _referralDate,
        status: ReferralStatus.pending,
      );

      context.read<SpecializedTrackingBloc>().add(AddReferralEvent(referral));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Referral')),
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
                  controller: _reasonController,
                  decoration: const InputDecoration(labelText: 'Reason for Referral *', border: OutlineInputBorder()),
                  maxLines: 2,
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _facilityController,
                  decoration: const InputDecoration(labelText: 'Target Facility *', border: OutlineInputBorder()),
                  validator: (String? value) => (value == null || value.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: const Text('Referral Date'),
                  subtitle: Text('${_referralDate.toLocal()}'.split(' ')[0]),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: _referralDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) setState(() => _referralDate = picked);
                  },
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Submit Referral'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
