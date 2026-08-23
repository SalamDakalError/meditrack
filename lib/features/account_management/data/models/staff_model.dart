import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../domain/entities/staff_member.dart';

class StaffModel extends StaffMember {
  const StaffModel({
    required super.uid,
    required super.email,
    required super.displayName,
    required super.role,
    required super.barangayId,
    required super.isActive,
  });

  factory StaffModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    return StaffModel(
      uid: doc.id,
      email: data['email'] as String? ?? '',
      displayName: data['displayName'] as String? ?? '',
      role: _parseRole(data['role'] as String?),
      barangayId: data['barangayId'] as String? ?? '',
      isActive: data['isActive'] as bool? ?? true,
    );
  }

  static UserRole _parseRole(String? role) {
    switch (role) {
      case 'admin':
        return UserRole.admin;
      case 'nurse':
        return UserRole.nurse;
      case 'bhw':
        return UserRole.bhw;
      case 'patient':
        return UserRole.patient;
      default:
        return UserRole.bhw;
    }
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'email': email,
      'displayName': displayName,
      'role': role.name,
      'barangayId': barangayId,
      'isActive': isActive,
    };
  }
}
