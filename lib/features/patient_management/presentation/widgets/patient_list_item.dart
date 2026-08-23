import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/patient.dart';
import '../pages/patient_details_page.dart';

class PatientListItem extends StatelessWidget {
  final Patient patient;

  const PatientListItem({
    super.key,
    required this.patient,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text(patient.lastName[0]),
      ),
      title: Text('${patient.lastName}, ${patient.firstName} ${patient.middleName}'),
      subtitle: Text(
        'DOB: ${DateFormat('MMM dd, yyyy').format(patient.birthDate)} | ${patient.barangay}',
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => PatientDetailsPage(patientId: patient.id),
          ),
        );
      },
    );
  }
}
