import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/app_user.dart';

class StaffMember extends Equatable {
  final String uid;
  final String email;
  final String displayName;
  final UserRole role;
  final String barangayId;
  final bool isActive;

  const StaffMember({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.role,
    required this.barangayId,
    required this.isActive,
  });

  @override
  List<Object?> get props => <Object?>[uid, email, displayName, role, barangayId, isActive];
}
