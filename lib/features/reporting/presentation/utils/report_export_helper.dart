import 'dart:io';
import 'package:csv/csv.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import '../../domain/entities/report_summary.dart';

class ReportExportHelper {
  static Future<void> exportToCsv(ReportSummary summary) async {
    final List<List<dynamic>> rows = <List<dynamic>>[];

    // Header
    rows.add(<String>[
      'Barangay',
      'Report Month',
      'Monthly Consultations',
      'Follow-up Completion Rate (%)',
      'Average Patient Satisfaction',
      '1 Star',
      '2 Stars',
      '3 Stars',
      '4 Stars',
      '5 Stars',
    ]);

    // Data row
    rows.add(<dynamic>[
      summary.barangay,
      DateFormat('MMMM yyyy').format(summary.reportMonth),
      summary.monthlyConsultations,
      summary.followUpCompletionRate.toStringAsFixed(2),
      summary.averageSurveyRating.toStringAsFixed(2),
      summary.surveyRatingDistribution[1] ?? 0,
      summary.surveyRatingDistribution[2] ?? 0,
      summary.surveyRatingDistribution[3] ?? 0,
      summary.surveyRatingDistribution[4] ?? 0,
      summary.surveyRatingDistribution[5] ?? 0,
    ]);

    final String csvContent = const ListToCsvConverter().convert(rows);
    final Directory directory = await getTemporaryDirectory();
    final String fileName = 'Report_${summary.barangay}_${DateFormat('yyyyMM').format(summary.reportMonth)}.csv';
    final File file = File('${directory.path}/$fileName');
    
    await file.writeAsString(csvContent);
    await Share.shareXFiles(<XFile>[XFile(file.path)], text: 'Barangay Health Report - CSV');
  }

  static Future<void> exportToPdf(ReportSummary summary) async {
    final pw.Document pdf = pw.Document();
    final String monthStr = DateFormat('MMMM yyyy').format(summary.reportMonth);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: <pw.Widget>[
              pw.Header(
                level: 0,
                child: pw.Text('Barangay Health Information System - Report'),
              ),
              pw.SizedBox(height: 20),
              pw.Text('Barangay: ${summary.barangay}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 18)),
              pw.Text('Report Period: $monthStr', style: const pw.TextStyle(fontSize: 16)),
              pw.Divider(),
              pw.SizedBox(height: 20),
              
              pw.Text('Key Performance Indicators', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14)),
              pw.SizedBox(height: 10),
              pw.Bullet(text: 'Total Consultations: ${summary.monthlyConsultations}'),
              pw.Bullet(text: 'Follow-up Completion Rate: ${summary.followUpCompletionRate.toStringAsFixed(1)}%'),
              pw.Bullet(text: 'Average Patient Satisfaction: ${summary.averageSurveyRating.toStringAsFixed(1)} / 5.0'),
              
              pw.SizedBox(height: 30),
              pw.Text('Patient Satisfaction Distribution', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14)),
              pw.SizedBox(height: 10),
              pw.Table(
                border: pw.TableBorder.all(),
                children: <pw.TableRow>[
                  pw.TableRow(
                    children: <pw.Widget>[
                      pw.Padding(padding: const pw.EdgeInsets.all(5), child: pw.Text('Rating', style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                      pw.Padding(padding: const pw.EdgeInsets.all(5), child: pw.Text('Count', style: pw.TextStyle(fontWeight: pw.FontWeight.bold))),
                    ],
                  ),
                  ...summary.surveyRatingDistribution.entries.map((MapEntry<int, int> entry) {
                    return pw.TableRow(
                      children: <pw.Widget>[
                        pw.Padding(padding: const pw.EdgeInsets.all(5), child: pw.Text('${entry.key} Stars')),
                        pw.Padding(padding: const pw.EdgeInsets.all(5), child: pw.Text(entry.value.toString())),
                      ],
                    );
                  }),
                ],
              ),
              pw.Spacer(),
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text('Generated on: ${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())}',
                    style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey)),
              ),
            ],
          );
        },
      ),
    );

    final Directory directory = await getTemporaryDirectory();
    final String fileName = 'Report_${summary.barangay}_${DateFormat('yyyyMM').format(summary.reportMonth)}.pdf';
    final File file = File('${directory.path}/$fileName');
    
    await file.writeAsBytes(await pdf.save());
    await Share.shareXFiles(<XFile>[XFile(file.path)], text: 'Barangay Health Report - PDF');
  }
}
