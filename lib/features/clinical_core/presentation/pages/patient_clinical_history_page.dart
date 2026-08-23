import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/clinical_bloc.dart';
import '../../domain/entities/consultation.dart';
import '../../domain/entities/medication.dart';
import '../../domain/entities/allergy.dart';
import '../../domain/entities/immunization.dart';
import 'add_consultation_page.dart';
import 'add_medication_page.dart';
import 'add_allergy_page.dart';
import 'add_immunization_page.dart';

class PatientClinicalHistoryPage extends StatefulWidget {
  final String patientId;
  final String patientName;

  const PatientClinicalHistoryPage({
    super.key,
    required this.patientId,
    required this.patientName,
  });

  @override
  State<PatientClinicalHistoryPage> createState() => _PatientClinicalHistoryPageState();
}

class _PatientClinicalHistoryPageState extends State<PatientClinicalHistoryPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    context.read<ClinicalBloc>().add(LoadClinicalDataEvent(widget.patientId));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.patientName),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const <Widget>[
            Tab(text: 'Consultations', icon: Icon(Icons.history_edu)),
            Tab(text: 'Medications', icon: Icon(Icons.medication)),
            Tab(text: 'Allergies', icon: Icon(Icons.warning_amber)),
            Tab(text: 'Immunizations', icon: Icon(Icons.vaccines)),
          ],
        ),
      ),
      body: BlocBuilder<ClinicalBloc, ClinicalState>(
        builder: (BuildContext context, ClinicalState state) {
          if (state is ClinicalLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ClinicalDataLoaded) {
            return TabBarView(
              controller: _tabController,
              children: <Widget>[
                _ConsultationList(patientId: widget.patientId, items: state.consultations),
                _MedicationList(patientId: widget.patientId, items: state.medications),
                _AllergyList(patientId: widget.patientId, items: state.allergies),
                _ImmunizationList(patientId: widget.patientId, items: state.immunizations),
              ],
            );
          } else if (state is ClinicalError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddAction(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddAction(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ListTile(
            leading: const Icon(Icons.history_edu),
            title: const Text('New Consultation'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute<void>(builder: (_) => AddConsultationPage(patientId: widget.patientId)));
            },
          ),
          ListTile(
            leading: const Icon(Icons.medication),
            title: const Text('Add Medication'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute<void>(builder: (_) => AddMedicationPage(patientId: widget.patientId)));
            },
          ),
          ListTile(
            leading: const Icon(Icons.warning_amber),
            title: const Text('Add Allergy'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute<void>(builder: (_) => AddAllergyPage(patientId: widget.patientId)));
            },
          ),
          ListTile(
            leading: const Icon(Icons.vaccines),
            title: const Text('Add Immunization'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute<void>(builder: (_) => AddImmunizationPage(patientId: widget.patientId)));
            },
          ),
        ],
      ),
    );
  }
}

class _ConsultationList extends StatelessWidget {
  final String patientId;
  final List<Consultation> items;
  const _ConsultationList({required this.patientId, required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const Center(child: Text('No consultations recorded.'));
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (BuildContext context, int index) {
        final Consultation item = items[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ExpansionTile(
            title: Text(item.chiefComplaint),
            subtitle: Text(item.date.toLocal().toString().split('.')[0]),
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (item.vitals != null) ...<Widget>[
                      const Text('Vitals', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('BP: ${item.vitals!.bloodPressure ?? "N/A"} | Temp: ${item.vitals!.temperature ?? "N/A"}°C'),
                      Text('HR: ${item.vitals!.pulseRate ?? "N/A"} bpm | RR: ${item.vitals!.respiratoryRate ?? "N/A"} bpm'),
                      const Divider(),
                    ],
                    const Text('Diagnosis', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(item.diagnosis),
                    const SizedBox(height: 8),
                    const Text('Plan', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(item.plan),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MedicationList extends StatelessWidget {
  final String patientId;
  final List<Medication> items;
  const _MedicationList({required this.patientId, required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const Center(child: Text('No medications recorded.'));
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (BuildContext context, int index) {
        final Medication item = items[index];
        return ListTile(
          leading: const Icon(Icons.medication, color: Colors.blue),
          title: Text(item.name),
          subtitle: Text('${item.dosage} - ${item.frequency}'),
          trailing: item.isActive ? const Icon(Icons.check_circle, color: Colors.green) : const Icon(Icons.cancel, color: Colors.grey),
        );
      },
    );
  }
}

class _AllergyList extends StatelessWidget {
  final String patientId;
  final List<Allergy> items;
  const _AllergyList({required this.patientId, required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const Center(child: Text('No allergies recorded.'));
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (BuildContext context, int index) {
        final Allergy item = items[index];
        return ListTile(
          leading: const Icon(Icons.warning, color: Colors.orange),
          title: Text(item.allergen),
          subtitle: Text('Reaction: ${item.reaction}'),
          trailing: Chip(label: Text(item.severity)),
        );
      },
    );
  }
}

class _ImmunizationList extends StatelessWidget {
  final String patientId;
  final List<Immunization> items;
  const _ImmunizationList({required this.patientId, required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const Center(child: Text('No immunizations recorded.'));
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (BuildContext context, int index) {
        final Immunization item = items[index];
        return ListTile(
          leading: const Icon(Icons.vaccines, color: Colors.green),
          title: Text(item.vaccineName),
          subtitle: Text('Dose #${item.doseNumber} - ${item.dateAdministered.toLocal().toString().split(' ')[0]}'),
        );
      },
    );
  }
}
