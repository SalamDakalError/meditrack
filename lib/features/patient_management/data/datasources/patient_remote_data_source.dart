import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import '../models/patient_model.dart';

abstract class PatientRemoteDataSource {
  Future<String> registerPatient(PatientModel patient);
  Future<void> updatePatient(PatientModel patient);
  Future<PatientModel> getPatientById(String id);
  Future<List<PatientModel>> searchPatients(String query, String barangay);
  Stream<List<PatientModel>> getRecentPatients(String barangay);
}

@LazySingleton(as: PatientRemoteDataSource)
class PatientRemoteDataSourceImpl implements PatientRemoteDataSource {
  final FirebaseFirestore firestore;

  PatientRemoteDataSourceImpl(this.firestore);

  @override
  Future<String> registerPatient(PatientModel patient) async {
    final DocumentReference<Map<String, dynamic>> docRef = await firestore.collection('patients').add(patient.toFirestore());
    return docRef.id;
  }

  @override
  Future<void> updatePatient(PatientModel patient) async {
    await firestore
        .collection('patients')
        .doc(patient.id)
        .update(patient.toFirestore());
  }

  @override
  Future<PatientModel> getPatientById(String id) async {
    final DocumentSnapshot<Map<String, dynamic>> doc = await firestore.collection('patients').doc(id).get();
    if (!doc.exists) {
      throw FirebaseException(
        plugin: 'cloud_firestore',
        code: 'not-found',
        message: 'Patient not found',
      );
    }
    return PatientModel.fromFirestore(doc);
  }

  @override
  Future<List<PatientModel>> searchPatients(String query, String barangay) async {
    // Search filtered by barangay to satisfy security rules
    Query<Map<String, dynamic>> firestoreQuery = firestore
        .collection('patients')
        .where('barangay', isEqualTo: barangay);
    
    if (query.isNotEmpty) {
      firestoreQuery = firestoreQuery
          .where('lastName', isGreaterThanOrEqualTo: query)
          .where('lastName', isLessThanOrEqualTo: '$query\uf8ff');
    }
    
    final QuerySnapshot<Map<String, dynamic>> snapshot = await firestoreQuery.get();
    
    return snapshot.docs.map<PatientModel>((QueryDocumentSnapshot<Map<String, dynamic>> doc) => PatientModel.fromFirestore(doc)).toList();
  }

  @override
  Stream<List<PatientModel>> getRecentPatients(String barangay) {
    return firestore
        .collection('patients')
        .where('barangay', isEqualTo: barangay)
        .orderBy('updatedAt', descending: true)
        .limit(20)
        .snapshots()
        .map<List<PatientModel>>((QuerySnapshot<Map<String, dynamic>> snapshot) =>
            snapshot.docs.map<PatientModel>((QueryDocumentSnapshot<Map<String, dynamic>> doc) => PatientModel.fromFirestore(doc)).toList());
  }
}
