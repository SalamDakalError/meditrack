import 'package:equatable/equatable.dart';

class Patient extends Equatable {
  final String id;
  final String firstName;
  final String lastName;
  final String middleName;
  final DateTime birthDate;
  final String gender;
  final String contactNumber;
  final String address;
  final String barangay;
  final String city;
  final String province;
  final String philHealthId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Patient({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.middleName,
    required this.birthDate,
    required this.gender,
    required this.contactNumber,
    required this.address,
    required this.barangay,
    required this.city,
    required this.province,
    required this.philHealthId,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => <Object?>[
        id,
        firstName,
        lastName,
        middleName,
        birthDate,
        gender,
        contactNumber,
        address,
        barangay,
        city,
        province,
        philHealthId,
        createdAt,
        updatedAt,
      ];
}
