import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';

pw.Widget buildProgressSection(
  double principalPaid,
  double progress,
  NumberFormat currency,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(
        "Repayment Progress",
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
      pw.Divider(),
      pw.Text("Principal Paid: ${currency.format(principalPaid)}"),
      pw.Text("Progress: ${(progress * 100).toStringAsFixed(1)}%"),
      pw.SizedBox(height: 30),
    ],
  );
}
