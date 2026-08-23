import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../clinical_core/domain/entities/allergy.dart';
import '../../../clinical_core/domain/entities/consultation.dart';
import '../../../clinical_core/domain/entities/immunization.dart';
import '../../../clinical_core/domain/entities/medication.dart';
import '../../../clinical_core/presentation/bloc/clinical_bloc.dart';
import '../../../clinical_core/presentation/pages/add_allergy_page.dart';
import '../../../clinical_core/presentation/pages/add_consultation_page.dart';
import '../../../clinical_core/presentation/pages/add_immunization_page.dart';
import '../../../clinical_core/presentation/pages/add_medication_page.dart';
import '../../../specialized_tracking/domain/entities/follow_up_reminder.dart';
import '../../../specialized_tracking/domain/entities/home_visit.dart';
import '../../../specialized_tracking/domain/entities/referral.dart';
import '../../../specialized_tracking/presentation/bloc/specialized_tracking_bloc.dart';
import '../../../specialized_tracking/presentation/pages/add_follow_up_page.dart';
import '../../../specialized_tracking/presentation/pages/add_home_visit_page.dart';
import '../../../specialized_tracking/presentation/pages/add_referral_page.dart';
import '../../domain/entities/patient.dart';
import '../bloc/patient_bloc.dart';

class PatientDetailsPage extends StatefulWidget {
  final String patientId;

  const PatientDetailsPage({super.key, required this.patientId});

  @override
  State<PatientDetailsPage> createState() => _PatientDetailsPageState();
}

class _PatientDetailsPageState extends State<PatientDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<PatientBloc>().add(GetPatientDetailsEvent(widget.patientId));
    context.read<ClinicalBloc>().add(LoadClinicalDataEvent(widget.patientId));
    context.read<SpecializedTrackingBloc>().add(LoadPatientTrackingDataEvent(widget.patientId));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Patient Record'),
          bottom: const TabBar(
            tabs: <Widget>[
              Tab(text: 'Profile', icon: Icon(Icons.person)),
              Tab(text: 'Clinical', icon: Icon(Icons.history_edu)),
              Tab(text: 'Tracking', icon: Icon(Icons.track_changes)),
            ],
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            _buildProfileTab(),
            _buildClinicalTab(),
            _buildTrackingTab(),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => AddConsultationPage(patientId: widget.patientId),
              ),
            );
          },
          label: const Text('Consultation'),
          icon: const Icon(Icons.add_moderator),
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return BlocBuilder<PatientBloc, PatientState>(
      builder: (BuildContext context, PatientState state) {
        if (state is PatientLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is PatientDetailsSuccess) {
          final Patient patient = state.patient;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildHeader(patient.lastName, patient.firstName, patient.middleName),
                const SizedBox(height: 24),
                _buildInfoSection('Personal Information', <Widget>[
                  _buildInfoTile('Birth Date', DateFormat('MMMM dd, yyyy').format(patient.birthDate)),
                  _buildInfoTile('Gender', patient.gender),
                  _buildInfoTile('PhilHealth ID', patient.philHealthId.isEmpty ? 'N/A' : patient.philHealthId),
                ]),
                const Divider(),
                _buildInfoSection('Contact & Address', <Widget>[
                  _buildInfoTile('Contact Number', patient.contactNumber.isEmpty ? 'N/A' : patient.contactNumber),
                  _buildInfoTile('Address', '${patient.address}, ${patient.barangay}, ${patient.city}, ${patient.province}'),
                ]),
              ],
            ),
          );
        } else if (state is PatientError) {
          return Center(child: Text(state.message));
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildClinicalTab() {
    return BlocBuilder<ClinicalBloc, ClinicalState>(
      builder: (BuildContext context, ClinicalState state) {
        if (state is ClinicalLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is ClinicalDataLoaded) {
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: <Widget>[
              _buildClinicalSection(
                'Recent Consultations',
                state.consultations.isEmpty
                    ? <Widget>[const Text('No records found.')]
                    : state.consultations.take(3).map<Widget>((Consultation c) => ListTile(
                          title: Text(c.diagnosis),
                          subtitle: Text(DateFormat('MMM dd, yyyy').format(c.date)),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () {
                            // TODO: Navigate to Consultation Details
                          },
                        )).toList(),
                  onAdd: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (BuildContext _) => AddConsultationPage(patientId: widget.patientId)))),
              const Divider(),
              _buildClinicalSection('Active Medications', state.medications.isEmpty
                  ? <Widget>[const Text('None')]
                  : state.medications.where((Medication m) => m.isActive).map<Widget>((Medication m) => ListTile(
                        title: Text(m.name),
                        subtitle: Text('${m.dosage} - ${m.frequency}'),
                      )).toList(),
                  onAdd: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (BuildContext _) => AddMedicationPage(patientId: widget.patientId)))),
              const Divider(),
              _buildClinicalSection('Allergies', state.allergies.isEmpty
                  ? <Widget>[const Text('No known allergies')]
                  : state.allergies.map<Widget>((Allergy a) => ListTile(
                        title: Text(a.allergen),
                        subtitle: Text('${a.reaction} (${a.severity})'),
                        leading: const Icon(Icons.warning, color: Colors.orange),
                      )).toList(),
                  onAdd: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (BuildContext _) => AddAllergyPage(patientId: widget.patientId)))),
              const Divider(),
              _buildClinicalSection('Immunizations', state.immunizations.isEmpty
                  ? <Widget>[const Text('No records found.')]
                  : state.immunizations.map<Widget>((Immunization i) => ListTile(
                        title: Text(i.vaccineName),
                        subtitle: Text('Dose #${i.doseNumber} - ${DateFormat('MMM dd, yyyy').format(i.dateAdministered)}'),
                        leading: const Icon(Icons.vaccines, color: Colors.blue),
                      )).toList(),
                  onAdd: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (BuildContext _) => AddImmunizationPage(patientId: widget.patientId)))),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildClinicalSection(String title, List<Widget> children, {VoidCallback? onAdd}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF00695C))),
            if (onAdd != null)
              IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: onAdd),
          ],
        ),
        ...children,
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildTrackingTab() {
    return BlocBuilder<SpecializedTrackingBloc, SpecializedTrackingState>(
      builder: (BuildContext context, SpecializedTrackingState state) {
        if (state is SpecializedTrackingLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SpecializedTrackingLoaded) {
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: <Widget>[
              _buildClinicalSection(
                'Follow-up Reminders',
                state.reminders.isEmpty
                    ? <Widget>[const Text('No pending follow-ups.')]
                    : state.reminders.map<Widget>((FollowUpReminder r) => ListTile(
                          title: Text(r.taskDescription),
                          subtitle: Text('Due: ${DateFormat('MMM dd, yyyy').format(r.dueDate)}'),
                          trailing: r.isCompleted
                              ? const Icon(Icons.check_circle, color: Colors.green)
                              : r.isMissed
                                  ? const Icon(Icons.error, color: Colors.red)
                                  : const Icon(Icons.schedule),
                        )).toList(),
                onAdd: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (BuildContext _) => AddFollowUpPage(patientId: widget.patientId))),
              ),
              const Divider(),
              _buildClinicalSection(
                'Referrals',
                state.patientReferrals.isEmpty
                    ? <Widget>[const Text('No referrals recorded.')]
                    : state.patientReferrals.map<Widget>((Referral r) => ListTile(
                          title: Text(r.facility),
                          subtitle: Text('${r.reasonForReferral}\nStatus: ${r.status.name.toUpperCase()}'),
                          trailing: const Icon(Icons.chevron_right),
                          isThreeLine: true,
                          onTap: () {
                            // TODO: View/Update referral outcome
                          },
                        )).toList(),
                onAdd: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (BuildContext _) => AddReferralPage(patientId: widget.patientId))),
              ),
              const Divider(),
              _buildClinicalSection(
                'Home Visits',
                state.homeVisits.isEmpty
                    ? <Widget>[const Text('No home visits recorded.')]
                    : state.homeVisits.map<Widget>((HomeVisit v) => ListTile(
                          title: Text(v.healthConcern),
                          subtitle: Text('${DateFormat('MMM dd, yyyy').format(v.date)} - ${v.patientCategory.name.toUpperCase()}'),
                          trailing: const Icon(Icons.chevron_right),
                        )).toList(),
                onAdd: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (BuildContext _) => AddHomeVisitPage(patientId: widget.patientId))),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildHeader(String last, String first, String middle) {
    return Row(
      children: <Widget>[
        CircleAvatar(
          radius: 40,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Text(
            last[0],
            style: TextStyle(fontSize: 32, color: Theme.of(context).colorScheme.onPrimaryContainer),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '$last, $first',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                middle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF00695C)),
        ),
        const SizedBox(height: 8),
        ...children,
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
