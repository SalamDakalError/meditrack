import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/patient.dart';

part 'patient_model.g.dart';

@JsonSerializable()
class PatientModel extends Patient {
  const PatientModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    required super.middleName,
    required super.birthDate,
    required super.gender,
    required super.contactNumber,
    required super.address,
    required super.barangay,
    required super.city,
    required super.province,
    required super.philHealthId,
    required super.createdAt,
    required super.updatedAt,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) =>
      _$PatientModelFromJson(json);

  Map<String, dynamic> toJson() => _$PatientModelToJson(this);

  factory PatientModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return PatientModel(
      id: doc.id,
      firstName: data['firstName'] as String? ?? '',
      lastName: data['lastName'] as String? ?? '',
      middleName: data['middleName'] as String? ?? '',
      birthDate: (data['birthDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      gender: data['gender'] as String? ?? '',
      contactNumber: data['contactNumber'] as String? ?? '',
      address: data['address'] as String? ?? '',
      barangay: data['barangay'] as String? ?? '',
      city: data['city'] as String? ?? '',
      province: data['province'] as String? ?? '',
      philHealthId: data['philHealthId'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  factory PatientModel.fromEntity(Patient patient) {
    return PatientModel(
      id: patient.id,
      firstName: patient.firstName,
      lastName: patient.lastName,
      middleName: patient.middleName,
      birthDate: patient.birthDate,
      gender: patient.gender,
      contactNumber: patient.contactNumber,
      address: patient.address,
      barangay: patient.barangay,
      city: patient.city,
      province: patient.province,
      philHealthId: patient.philHealthId,
      createdAt: patient.createdAt,
      updatedAt: patient.updatedAt,
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'firstName': firstName,
      'lastName': lastName,
      'middleName': middleName,
      'birthDate': Timestamp.fromDate(birthDate),
      'gender': gender,
      'contactNumber': contactNumber,
      'address': address,
      'barangay': barangay,
      'city': city,
      'province': province,
      'philHealthId': philHealthId,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
