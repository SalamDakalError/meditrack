// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patient_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatientModel _$PatientModelFromJson(Map<String, dynamic> json) => PatientModel(
  id: json['id'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  middleName: json['middleName'] as String,
  birthDate: DateTime.parse(json['birthDate'] as String),
  gender: json['gender'] as String,
  contactNumber: json['contactNumber'] as String,
  address: json['address'] as String,
  barangay: json['barangay'] as String,
  city: json['city'] as String,
  province: json['province'] as String,
  philHealthId: json['philHealthId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$PatientModelToJson(PatientModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'middleName': instance.middleName,
      'birthDate': instance.birthDate.toIso8601String(),
      'gender': instance.gender,
      'contactNumber': instance.contactNumber,
      'address': instance.address,
      'barangay': instance.barangay,
      'city': instance.city,
      'province': instance.province,
      'philHealthId': instance.philHealthId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
