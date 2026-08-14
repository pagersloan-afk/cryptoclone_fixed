import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';

pw.Widget buildAmortizationSection(
  List<Map<String, dynamic>> amortization,
  NumberFormat currency,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(
        "Amortization Schedule",
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 10),
      pw.Table.fromTextArray(
        headers: [
          "Month",
          "Date",
          "Payment",
          "Principal",
          "Interest",
          "Balance",
        ],
        data: amortization.map((row) {
          final date = row["date"] as DateTime;
          return [
            row["monthIndex"].toString(),
            DateFormat("MMM yyyy").format(date),
            currency.format(row["payment"]),
            currency.format(row["principal"]),
            currency.format(row["interest"]),
            currency.format(row["balance"]),
          ];
        }).toList(),
        cellStyle: const pw.TextStyle(fontSize: 9),
        headerStyle: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
        headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
      ),
      pw.SizedBox(height: 20),
    ],
  );
}
