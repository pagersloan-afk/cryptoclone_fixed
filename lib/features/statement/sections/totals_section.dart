import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';

pw.Widget buildTotalsSection(
  Map<int, Map<String, double>> yearlyTotals,
  double totalPayment,
  double totalPrincipal,
  double totalInterestCalc,
  NumberFormat currency,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(
        "Yearly Totals",
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 10),
      pw.Table.fromTextArray(
        headers: ["Year", "Payment", "Principal", "Interest"],
        data: yearlyTotals.entries.map((e) {
          return [
            e.key.toString(),
            currency.format(e.value["payment"]!),
            currency.format(e.value["principal"]!),
            currency.format(e.value["interest"]!),
          ];
        }).toList(),
        cellStyle: const pw.TextStyle(fontSize: 9),
        headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
        headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      ),
      pw.SizedBox(height: 20),
      pw.Text(
        "Final Totals",
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 10),
      pw.Table.fromTextArray(
        headers: ["Total Payment", "Total Principal", "Total Interest"],
        data: [
          [
            currency.format(totalPayment),
            currency.format(totalPrincipal),
            currency.format(totalInterestCalc),
          ],
        ],
        cellStyle: const pw.TextStyle(fontSize: 9),
        headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
        headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      ),
    ],
  );
}
