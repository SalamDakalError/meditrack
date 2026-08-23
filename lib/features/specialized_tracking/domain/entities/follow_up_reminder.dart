import 'package:equatable/equatable.dart';

class FollowUpReminder extends Equatable {
  final String id;
  final String patientId;
  final String barangay;
  final DateTime dueDate;
  final String taskDescription;
  final bool isCompleted;
  final bool isMissed;

  const FollowUpReminder({
    required this.id,
    required this.patientId,
    required this.barangay,
    required this.dueDate,
    required this.taskDescription,
    required this.isCompleted,
    this.isMissed = false,
  });

  @override
  List<Object?> get props => <Object?>[id, patientId, barangay, dueDate, taskDescription, isCompleted, isMissed];
}
