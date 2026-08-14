import 'package:pdf/widgets.dart' as pw;
import 'package:intl/intl.dart';

pw.Widget buildSummarySection(
  double approvedAmount,
  int termMonths,
  double apy,
  String repaymentType,
  double monthlyPayment,
  double totalInterest,
  double totalPaid,
  double remainingBalance,
  NumberFormat currency,
) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(
        "Loan Summary",
        style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
      ),
      pw.Divider(),
      pw.Text("Approved Amount: ${currency.format(approvedAmount)}"),
      pw.Text("Term: $termMonths months"),
      pw.Text("APY: ${apy.toStringAsFixed(2)}%"),
      pw.Text("Repayment Type: $repaymentType"),
      pw.Text("Monthly Payment: ${currency.format(monthlyPayment)}"),
      pw.Text("Total Interest (model): ${currency.format(totalInterest)}"),
      pw.Text("Total Paid (model): ${currency.format(totalPaid)}"),
      pw.Text("Remaining Balance: ${currency.format(remainingBalance)}"),
      pw.SizedBox(height: 30),
    ],
  );
}
