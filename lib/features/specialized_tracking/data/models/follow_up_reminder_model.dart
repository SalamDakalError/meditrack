import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/follow_up_reminder.dart';

class FollowUpReminderModel extends FollowUpReminder {
  const FollowUpReminderModel({
    required super.id,
    required super.patientId,
    required super.barangay,
    required super.dueDate,
    required super.taskDescription,
    required super.isCompleted,
    super.isMissed,
  });

  factory FollowUpReminderModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final Map<String, dynamic> data = doc.data() ?? <String, dynamic>{};
    final DateTime dueDate = (data['dueDate'] as Timestamp?)?.toDate() ?? DateTime.now();
    final bool isCompleted = data['isCompleted'] as bool? ?? false;
    final bool isMissed = data['isMissed'] as bool? ?? false;

    return FollowUpReminderModel(
      id: doc.id,
      patientId: data['patientId'] as String? ?? '',
      barangay: data['barangay'] as String? ?? '',
      dueDate: dueDate,
      taskDescription: data['taskDescription'] as String? ?? '',
      isCompleted: isCompleted,
      isMissed: isMissed,
    );
  }

  Map<String, dynamic> toFirestore() {
    return <String, dynamic>{
      'patientId': patientId,
      'barangay': barangay,
      'dueDate': Timestamp.fromDate(dueDate),
      'taskDescription': taskDescription,
      'isCompleted': isCompleted,
      'isMissed': isMissed,
    };
  }
}
