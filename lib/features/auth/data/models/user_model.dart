import 'package:firebase_auth/firebase_auth.dart' as firebase;
import '../../domain/entities/app_user.dart';

class UserModel extends AppUser {
  const UserModel({
    required super.uid,
    required super.email,
    required super.displayName,
    required super.role,
    required super.barangay,
  });

  factory UserModel.fromFirebaseUser(firebase.User user, Map<String, dynamic> claims) {
    return UserModel(
      uid: user.uid,
      email: user.email ?? '',
      displayName: user.displayName ?? '',
      role: _parseRole(claims['role'] as String?),
      barangay: claims['barangayId'] as String? ?? claims['barangay'] as String? ?? '',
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
}
