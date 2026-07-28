import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter/foundation.dart' show kIsWeb;

// Only available on Web
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

// Mobile PDF viewer
import 'package:printing/printing.dart';

class StatementPdfScreen extends StatefulWidget {
  final String investorId;
  final String loanId;

  const StatementPdfScreen({
    super.key,
    required this.investorId,
    required this.loanId,
  });

  @override
  State<StatementPdfScreen> createState() => _StatementPdfScreenState();
}

class _StatementPdfScreenState extends State<StatementPdfScreen> {
  Map<String, dynamic>? loan;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadLoan();
  }

  Future<void> _loadLoan() async {
    final doc = await FirebaseFirestore.instance
        .collection("Loans")
        .doc(widget.loanId)
        .get();

    loan = doc.data();
    loading = false;
    setState(() {});

    // Web → open PDF in new tab immediately
    if (kIsWeb && loan != null) {
      final pdfBytes = await _generatePdf();
      final blob = html.Blob([pdfBytes], 'application/pdf');
      final url = html.Url.createObjectUrlFromBlob(blob);

      html.window.open(url, "_blank");
      html.Url.revokeObjectUrl(url);

      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) Navigator.pop(context);
      });
    }
  }

  // Safe extract helper
  T _safe<T>(dynamic value, T fallback) {
    if (value == null) return fallback;
    if (value is T) return value;
    if (value is num && T == double) return value.toDouble() as T;
    if (value is num && T == int) return value.toInt() as T;
    return fallback;
  }

  // Amortization schedule builder
  List<Map<String, dynamic>> _buildAmortizationSchedule({
    required double principal,
    required double monthlyPayment,
    required double annualRate,
    required int months,
    required DateTime startDate,
  }) {
    final schedule = <Map<String, dynamic>>[];

    double balance = principal;
    final monthlyRate = annualRate / 100 / 12;
    DateTime current = startDate;

    for (int i = 1; i <= months; i++) {
      final interest = balance * monthlyRate;
      final principalPaid = monthlyPayment - interest;
      balance = (balance - principalPaid).clamp(0, double.infinity);

      schedule.add({
        "monthIndex": i,
        "date": current,
        "payment": monthlyPayment,
        "principal": principalPaid,
        "interest": interest,
        "balance": balance,
      });

      current = DateTime(current.year, current.month + 1, current.day);
    }

    return schedule;
  }

  // Generate PDF bytes
  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();
    final currency = NumberFormat.currency(symbol: "\$", decimalDigits: 2);

    final approvedAmount = _safe<double>(loan?['approvedAmount'], 0);
    final monthlyPayment = _safe<double>(loan?['monthlyPayment'], 0);
    final totalInterest = _safe<double>(loan?['totalInterest'], 0);
    final totalPaid = _safe<double>(loan?['totalPaid'], 0);
    final remainingBalance = _safe<double>(loan?['remainingBalance'], 0);
    final termMonths = _safe<int>(loan?['approvedTermMonths'], 0);
    final apy = _safe<double>(loan?['approvedApy'], 0);
    final repaymentType =
        (loan?['approvedRepaymentType'] ??
                loan?['requestedRepaymentType'] ??
                '')
            .toString();
    final reason = (loan?['reason'] ?? '').toString();

    final principalPaid = (approvedAmount - remainingBalance).clamp(
      0,
      approvedAmount,
    );
    final progress = approvedAmount > 0
        ? (principalPaid / approvedAmount)
        : 0.0;

    final createdAt = loan?['createdAt'];
    final updatedAt = loan?['updatedAt'];
    DateTime startDate = DateTime.now();
    DateTime? createdDate;
    DateTime? updatedDate;

    if (createdAt is Timestamp) {
      createdDate = createdAt.toDate();
      startDate = createdDate;
    }
    if (updatedAt is Timestamp) {
      updatedDate = updatedAt.toDate();
    }

    // Build amortization schedule
    final amortization = _buildAmortizationSchedule(
      principal: approvedAmount,
      monthlyPayment: monthlyPayment,
      annualRate: apy,
      months: termMonths,
      startDate: startDate,
    );

    // Yearly totals
    final yearlyTotals = <int, Map<String, double>>{};
    for (var row in amortization) {
      final year = (row["date"] as DateTime).year;
      yearlyTotals.putIfAbsent(
        year,
        () => {"payment": 0, "principal": 0, "interest": 0},
      );

      yearlyTotals[year]!["payment"] =
          yearlyTotals[year]!["payment"]! + (row["payment"] as double);
      yearlyTotals[year]!["principal"] =
          yearlyTotals[year]!["principal"]! + (row["principal"] as double);
      yearlyTotals[year]!["interest"] =
          yearlyTotals[year]!["interest"]! + (row["interest"] as double);
    }

    // Final totals
    final totalPayment = amortization.fold<double>(
      0.0,
      (sum, row) => sum + (row["payment"] as double),
    );
    final totalPrincipal = amortization.fold<double>(
      0.0,
      (sum, row) => sum + (row["principal"] as double),
    );
    final totalInterestCalc = amortization.fold<double>(
      0.0,
      (sum, row) => sum + (row["interest"] as double),
    );

    pdf.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(margin: const pw.EdgeInsets.all(32)),
        build: (context) => [
          // Header: Company branding
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                "Investors Solution LLC",
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                "www.igegllc.com",
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.Text(
                "2972 Nostrand Ave, Brooklyn, NY 11229",
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.Text(
                "PO Box 1612, Southampton, NY 11969",
                style: const pw.TextStyle(fontSize: 10),
              ),
              pw.Text(
                "Mobile: (917) 336-2521",
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          ),

          pw.SizedBox(height: 24),

          pw.Text(
            "Loan Statement",
            style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
          ),
          pw.Divider(),

          pw.SizedBox(height: 12),
          pw.Text("Loan ID: ${widget.loanId}"),
          pw.Text("Investor ID: ${widget.investorId}"),
          if (reason.isNotEmpty) pw.Text("Purpose: $reason"),
          if (createdDate != null)
            pw.Text("Created At: ${DateFormat.yMMMEd().format(createdDate)}"),
          if (updatedDate != null)
            pw.Text("Last Updated: ${DateFormat.yMMMEd().format(updatedDate)}"),

          pw.SizedBox(height: 20),

          // Loan Summary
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

          // Repayment Progress
          pw.Text(
            "Repayment Progress",
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.Divider(),

          pw.Text("Principal Paid: ${currency.format(principalPaid)}"),
          pw.Text("Progress: ${(progress * 100).toStringAsFixed(1)}%"),

          pw.SizedBox(height: 30),

          // Amortization Schedule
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
                currency.format(row["payment"] as double),
                currency.format(row["principal"] as double),
                currency.format(row["interest"] as double),
                currency.format(row["balance"] as double),
              ];
            }).toList(),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerStyle: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
            rowDecoration: const pw.BoxDecoration(
              border: pw.Border(
                bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.3),
              ),
            ),
          ),

          pw.SizedBox(height: 20),

          // Yearly Totals
          pw.Text(
            "Yearly Totals",
            style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 10),

          pw.Table.fromTextArray(
            headers: ["Year", "Payment", "Principal", "Interest"],
            data: yearlyTotals.entries.map((e) {
              final year = e.key;
              final vals = e.value;
              return [
                year.toString(),
                currency.format(vals["payment"]!),
                currency.format(vals["principal"]!),
                currency.format(vals["interest"]!),
              ];
            }).toList(),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerStyle: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
          ),

          pw.SizedBox(height: 20),

          // Final Totals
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
            headerStyle: pw.TextStyle(
              fontSize: 10,
              fontWeight: pw.FontWeight.bold,
            ),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey300),
          ),

          pw.SizedBox(height: 30),

          // Footer
          pw.Divider(),
          pw.Text(
            "Generated on ${DateFormat.yMMMEd().format(DateTime.now())}",
            style: const pw.TextStyle(fontSize: 12),
          ),
          pw.Text(
            "This statement is issued by Investors Solution LLC.",
            style: const pw.TextStyle(fontSize: 12),
          ),
        ],
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        backgroundColor: Color(0xFF0F0F0F),
        body: Center(
          child: CircularProgressIndicator(color: Colors.tealAccent),
        ),
      );
    }

    if (kIsWeb) {
      return const Scaffold(
        backgroundColor: Color(0xFF0F0F0F),
        body: Center(
          child: Text(
            "Opening PDF in new tab...",
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Loan Statement PDF",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: PdfPreview(
        build: (format) => _generatePdf(),
        allowPrinting: true,
        allowSharing: true,
        canChangeOrientation: false,
        canChangePageFormat: false,
        pdfFileName: "InvestorsSolutionLLC_Loan_Statement_${widget.loanId}.pdf",
      ),
    );
  }
}
