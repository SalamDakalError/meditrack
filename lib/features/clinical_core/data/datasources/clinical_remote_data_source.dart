import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import '../models/consultation_model.dart';
import '../models/medication_model.dart';
import '../models/allergy_model.dart';
import '../models/immunization_model.dart';

abstract class ClinicalRemoteDataSource {
  Future<String> addConsultation(ConsultationModel consultation);
  Stream<List<ConsultationModel>> getConsultations(String patientId);

  Future<String> addMedication(MedicationModel medication);
  Stream<List<MedicationModel>> getMedications(String patientId);

  Future<String> addAllergy(AllergyModel allergy);
  Stream<List<AllergyModel>> getAllergies(String patientId);

  Future<String> addImmunization(ImmunizationModel immunization);
  Stream<List<ImmunizationModel>> getImmunizations(String patientId);
}

@LazySingleton(as: ClinicalRemoteDataSource)
class ClinicalRemoteDataSourceImpl implements ClinicalRemoteDataSource {
  final FirebaseFirestore firestore;

  ClinicalRemoteDataSourceImpl(this.firestore);

  @override
  Future<String> addConsultation(ConsultationModel consultation) async {
    final DocumentSnapshot<Map<String, dynamic>> patientDoc = await firestore.collection('patients').doc(consultation.patientId).get();
    final dynamic dataSnapshot = patientDoc.data();
    final Map<String, dynamic> patientData = (dataSnapshot as Map<String, dynamic>?) ?? <String, dynamic>{};
    final String barangay = (patientData['barangay'] as String?) ?? '';
    
    final Map<String, dynamic> data = consultation.toFirestore();
    data['barangay'] = barangay;

    // Remove vitals from main doc to store in sub-collection
    final Map<String, dynamic>? vitalsData = data.remove('vitals') as Map<String, dynamic>?;

    final DocumentReference<Map<String, dynamic>> docRef = await firestore
        .collection('patients')
        .doc(consultation.patientId)
        .collection('consultations')
        .add(data);
    
    if (vitalsData != null) {
      vitalsData['barangay'] = barangay;
      await docRef.collection('vitals').doc('latest').set(vitalsData);
    }

    return docRef.id;
  }

  @override
  Stream<List<ConsultationModel>> getConsultations(String patientId) {
    return firestore
        .collection('patients')
        .doc(patientId)
        .collection('consultations')
        .orderBy('date', descending: true)
        .snapshots()
        .asyncMap((QuerySnapshot<Map<String, dynamic>> snapshot) async {
          final List<ConsultationModel> consultations = <ConsultationModel>[];
          for (final QueryDocumentSnapshot<Map<String, dynamic>> doc in snapshot.docs) {
            final DocumentSnapshot<Map<String, dynamic>> vitalsSnap =
                await doc.reference.collection('vitals').doc('latest').get();
            final Map<String, dynamic> data = doc.data();
            if (vitalsSnap.exists) {
              data['vitals'] = vitalsSnap.data();
            }
            consultations.add(ConsultationModel.fromFirestore(doc));
          }
          return consultations;
        });
  }

  @override
  Future<String> addMedication(MedicationModel medication) async {
    final DocumentReference<Map<String, dynamic>> docRef = await firestore
        .collection('patients')
        .doc(medication.patientId)
        .collection('medications')
        .add(medication.toFirestore());
    return docRef.id;
  }

  @override
  Stream<List<MedicationModel>> getMedications(String patientId) {
    return firestore
        .collection('patients')
        .doc(patientId)
        .collection('medications')
        .orderBy('startDate', descending: true)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) => snapshot.docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => MedicationModel.fromFirestore(doc))
            .toList());
  }

  @override
  Future<String> addAllergy(AllergyModel allergy) async {
    final DocumentReference<Map<String, dynamic>> docRef = await firestore
        .collection('patients')
        .doc(allergy.patientId)
        .collection('allergies')
        .add(allergy.toFirestore());
    return docRef.id;
  }

  @override
  Stream<List<AllergyModel>> getAllergies(String patientId) {
    return firestore
        .collection('patients')
        .doc(patientId)
        .collection('allergies')
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) => snapshot.docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => AllergyModel.fromFirestore(doc))
            .toList());
  }

  @override
  Future<String> addImmunization(ImmunizationModel immunization) async {
    final DocumentReference<Map<String, dynamic>> docRef = await firestore
        .collection('patients')
        .doc(immunization.patientId)
        .collection('immunizations')
        .add(immunization.toFirestore());
    return docRef.id;
  }

  @override
  Stream<List<ImmunizationModel>> getImmunizations(String patientId) {
    return firestore
        .collection('patients')
        .doc(patientId)
        .collection('immunizations')
        .orderBy('dateAdministered', descending: true)
        .snapshots()
        .map((QuerySnapshot<Map<String, dynamic>> snapshot) => snapshot.docs
            .map((QueryDocumentSnapshot<Map<String, dynamic>> doc) => ImmunizationModel.fromFirestore(doc))
            .toList());
  }
}
