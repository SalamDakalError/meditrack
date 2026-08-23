import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/report_summary.dart';
import '../bloc/reporting_bloc.dart';
import '../bloc/reporting_event.dart';
import '../bloc/reporting_state.dart';
import '../utils/report_export_helper.dart';

class ReportsPage extends StatefulWidget {
  final String barangay;

  const ReportsPage({super.key, required this.barangay});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  DateTime _selectedMonth = DateTime.now();

  @override
  void initState() {
    super.initState();
    _loadReport();
  }

  void _loadReport() {
    context.read<ReportingBloc>().add(
          LoadReportEvent(barangay: widget.barangay, month: _selectedMonth),
        );
  }

  void _showExportOptions(BuildContext context, ReportSummary summary) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.table_chart, color: Colors.green),
                title: const Text('Export to CSV'),
                onTap: () {
                  Navigator.pop(context);
                  ReportExportHelper.exportToCsv(summary);
                },
              ),
              ListTile(
                leading: const Icon(Icons.picture_as_pdf, color: Colors.red),
                title: const Text('Export to PDF'),
                onTap: () {
                  Navigator.pop(context);
                  ReportExportHelper.exportToPdf(summary);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barangay Health Report'),
        actions: <Widget>[
          BlocBuilder<ReportingBloc, ReportingState>(
            builder: (BuildContext context, ReportingState state) {
              if (state is! ReportLoaded) return const SizedBox.shrink();
              return IconButton(
                icon: const Icon(Icons.download),
                onPressed: () => _showExportOptions(context, state.summary),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          _buildMonthPicker(),
          Expanded(
            child: BlocBuilder<ReportingBloc, ReportingState>(
              builder: (BuildContext context, ReportingState state) {
                if (state is ReportingLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ReportLoaded) {
                  return _buildReportContent(state.summary);
                } else if (state is ReportingError) {
                  return Center(child: Text(state.message));
                }
                return const Center(child: Text('Select a month to load report'));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthPicker() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            DateFormat('MMMM yyyy').format(_selectedMonth),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          ElevatedButton(
            onPressed: () async {
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: _selectedMonth,
                firstDate: DateTime(2020),
                lastDate: DateTime.now(),
              );
              if (picked != null && picked != _selectedMonth) {
                setState(() {
                  _selectedMonth = picked;
                });
                _loadReport();
              }
            },
            child: const Text('Change Month'),
          ),
        ],
      ),
    );
  }

  Widget _buildReportContent(ReportSummary summary) {
    final int totalSurveys = summary.surveyRatingDistribution.values.isEmpty 
        ? 0 
        : summary.surveyRatingDistribution.values.reduce((int a, int b) => a + b);
    
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        _buildStatCard(
          'Monthly Consultations',
          summary.monthlyConsultations.toString(),
          Icons.people,
          Colors.blue,
        ),
        _buildStatCard(
          'Follow-up Completion Rate',
          '${summary.followUpCompletionRate.toStringAsFixed(1)}%',
          Icons.check_circle,
          Colors.green,
        ),
        _buildStatCard(
          'Average Patient Satisfaction',
          '${summary.averageSurveyRating.toStringAsFixed(1)} / 5.0',
          Icons.star,
          Colors.amber,
        ),
        const SizedBox(height: 24),
        const Text(
          'Satisfaction Distribution',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ...summary.surveyRatingDistribution.entries.map((MapEntry<int, int> entry) {
          final double progressValue = totalSurveys > 0
              ? entry.value / totalSurveys
              : 0;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              children: <Widget>[
                SizedBox(width: 60, child: Text('${entry.key} Stars')),
                Expanded(
                  child: LinearProgressIndicator(
                    value: progressValue,
                    backgroundColor: Colors.grey[200],
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.amber),
                  ),
                ),
                const SizedBox(width: 16),
                Text(entry.value.toString()),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.1),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
