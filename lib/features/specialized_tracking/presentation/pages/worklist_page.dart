import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/specialized_tracking_bloc.dart';
import '../../domain/entities/follow_up_reminder.dart';

class WorklistPage extends StatefulWidget {
  const WorklistPage({super.key});

  @override
  State<WorklistPage> createState() => _WorklistPageState();
}

class _WorklistPageState extends State<WorklistPage> {
  @override
  void initState() {
    super.initState();
    final AuthState authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      final String barangay = authState.user.barangay;
      context.read<SpecializedTrackingBloc>().add(LoadWorklistEvent(barangay));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BHW Worklist'),
      ),
      body: BlocBuilder<SpecializedTrackingBloc, SpecializedTrackingState>(
        builder: (BuildContext context, SpecializedTrackingState state) {
          if (state is SpecializedTrackingLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is SpecializedTrackingLoaded) {
            final List<FollowUpReminder> activeReminders = state.reminders.where((FollowUpReminder r) => !r.isCompleted).toList();
            
            if (activeReminders.isEmpty) {
              return const Center(child: Text('No pending tasks for today.'));
            }

            return ListView.builder(
              itemCount: activeReminders.length,
              itemBuilder: (BuildContext context, int index) {
                final FollowUpReminder reminder = activeReminders[index];
                return _ReminderTile(reminder: reminder);
              },
            );
          } else if (state is SpecializedTrackingError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _ReminderTile extends StatelessWidget {
  final FollowUpReminder reminder;

  const _ReminderTile({required this.reminder});

  @override
  Widget build(BuildContext context) {
    final bool isMissed = reminder.isMissed;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: isMissed ? Colors.red[50] : null,
      child: ListTile(
        leading: Icon(
          isMissed ? Icons.error_outline : Icons.calendar_today,
          color: isMissed ? Colors.red : Colors.teal,
        ),
        title: Text(
          reminder.taskDescription,
          style: TextStyle(fontWeight: isMissed ? FontWeight.bold : FontWeight.normal),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Due: ${DateFormat('MMM dd, yyyy').format(reminder.dueDate)}'),
            if (isMissed)
              const Text(
                'MISSED APPOINTMENT',
                style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold),
              ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.check_circle_outline),
          onPressed: () {
            context.read<SpecializedTrackingBloc>().add(CompleteFollowUpEvent(reminder.id));
          },
        ),
      ),
    );
  }
}
