import 'package:equatable/equatable.dart';

enum UserRole { admin, nurse, bhw, patient }

class AppUser extends Equatable {
  final String uid;
  final String email;
  final String displayName;
  final UserRole role;
  final String barangay;

  const AppUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.role,
    required this.barangay,
  });

  @override
  List<Object?> get props => <Object?>[uid, email, displayName, role, barangay];
}
