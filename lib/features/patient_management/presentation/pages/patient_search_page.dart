import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/patient_bloc.dart';
import '../widgets/patient_list_item.dart';
import 'patient_registration_page.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../reporting/presentation/pages/reports_page.dart';
import '../../../specialized_tracking/presentation/pages/worklist_page.dart';

class PatientSearchPage extends StatefulWidget {
  const PatientSearchPage({super.key});

  @override
  State<PatientSearchPage> createState() => _PatientSearchPageState();
}

class _PatientSearchPageState extends State<PatientSearchPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patient Search'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Reports',
            onPressed: () {
              final AuthState authState = context.read<AuthBloc>().state;
              if (authState is Authenticated) {
                Navigator.push<void>(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext _) => ReportsPage(barangay: authState.user.barangay),
                  ),
                );
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.assignment),
            tooltip: 'Worklist',
            onPressed: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(builder: (BuildContext _) => const WorklistPage()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by last name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    final AuthState authState = context.read<AuthBloc>().state;
                    if (authState is Authenticated) {
                      context.read<PatientBloc>().add(
                        SearchPatientsEvent('', authState.user.barangay),
                      );
                    }
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onChanged: (String value) {
                final AuthState authState = context.read<AuthBloc>().state;
                if (authState is Authenticated) {
                  context.read<PatientBloc>().add(
                    SearchPatientsEvent(value, authState.user.barangay),
                  );
                }
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<PatientBloc, PatientState>(
              builder: (BuildContext context, PatientState state) {
                if (state is PatientLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is PatientSearchSuccess) {
                  if (state.patients.isEmpty) {
                    return const Center(child: Text('No patients found.'));
                  }
                  return ListView.separated(
                    itemCount: state.patients.length,
                    separatorBuilder: (BuildContext context, int index) => const Divider(),
                    itemBuilder: (BuildContext context, int index) {
                      return PatientListItem(patient: state.patients[index]);
                    },
                  );
                } else if (state is PatientError) {
                  return Center(child: Text(state.message));
                }
                return const Center(child: Text('Start searching for patients.'));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push<void>(
            context,
            MaterialPageRoute<void>(
              builder: (BuildContext context) => const PatientRegistrationPage(),
            ),
          );
        },
        label: const Text('New Patient'),
        icon: const Icon(Icons.person_add),
      ),
    );
  }
}
