import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:html' as html;

// ⭐ Modular sections
import 'sections/header_section.dart';
import 'sections/summary_section.dart';
import 'sections/progress_section.dart';
import 'sections/amortization_section.dart';
import 'sections/totals_section.dart';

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

  T _safe<T>(dynamic value, T fallback) {
    if (value == null) return fallback;
    if (value is T) return value;
    if (value is num && T == double) return value.toDouble() as T;
    if (value is num && T == int) return value.toInt() as T;
    return fallback;
  }

  // ⭐ NEW amortization builder (Option A)
  List<Map<String, dynamic>> _buildAmortizationSchedule({
    required double principal,
    required double monthlyPayment,
    required double annualRate,
    required int months,
    required DateTime startDate,
    required String repaymentType,
  }) {
    final schedule = <Map<String, dynamic>>[];

    double balance = principal;
    final monthlyRate = annualRate / 100 / 12;
    DateTime current = startDate;

    for (int i = 1; i <= months; i++) {
      double payment;
      double interest;
      double principalPaid;

      if (repaymentType == "balloon" || repaymentType == "interest_only") {
        interest = balance * monthlyRate;

        if (i == months) {
          payment = interest + balance;
          principalPaid = balance;
          balance = 0;
        } else {
          payment = interest;
          principalPaid = 0;
          balance = principal;
        }
      } else if (repaymentType == "fixed_principal") {
        final fixedPrincipal = principal / months;
        interest = balance * monthlyRate;
        payment = fixedPrincipal + interest;
        principalPaid = fixedPrincipal;
        balance = (balance - principalPaid).clamp(0, double.infinity);
      } else {
        interest = balance * monthlyRate;
        principalPaid = monthlyPayment - interest;
        payment = monthlyPayment;
        balance = (balance - principalPaid).clamp(0, double.infinity);
      }

      schedule.add({
        "monthIndex": i,
        "date": current,
        "payment": payment,
        "principal": principalPaid,
        "interest": interest,
        "balance": balance,
      });

      current = DateTime(current.year, current.month + 1, current.day);
    }

    return schedule;
  }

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

    final principalPaid = ((approvedAmount - remainingBalance).clamp(
      0,
      approvedAmount,
    )).toDouble();

    final progress = approvedAmount > 0
        ? (principalPaid / approvedAmount)
        : 0.0;

    DateTime startDate = DateTime.now();
    if (loan?['createdAt'] is Timestamp) {
      startDate = (loan?['createdAt'] as Timestamp).toDate();
    }

    // ⭐ Build amortization schedule with balloon fix
    final amortization = _buildAmortizationSchedule(
      principal: approvedAmount,
      monthlyPayment: monthlyPayment,
      annualRate: apy,
      months: termMonths,
      startDate: startDate,
      repaymentType: repaymentType,
    );

    // ⭐ Compute yearly totals
    final yearlyTotals = <int, Map<String, double>>{};
    for (var row in amortization) {
      final year = (row["date"] as DateTime).year;
      yearlyTotals.putIfAbsent(
        year,
        () => {"payment": 0, "principal": 0, "interest": 0},
      );
      yearlyTotals[year]!["payment"] =
          yearlyTotals[year]!["payment"]! + row["payment"];
      yearlyTotals[year]!["principal"] =
          yearlyTotals[year]!["principal"]! + row["principal"];
      yearlyTotals[year]!["interest"] =
          yearlyTotals[year]!["interest"]! + row["interest"];
    }

    // ⭐ Final totals
    final totalPayment = amortization.fold<double>(
      0.0,
      (sum, row) => sum + row["payment"],
    );
    final totalPrincipal = amortization.fold<double>(
      0.0,
      (sum, row) => sum + row["principal"],
    );
    final totalInterestCalc = amortization.fold<double>(
      0.0,
      (sum, row) => sum + row["interest"],
    );

    pdf.addPage(
      pw.MultiPage(
        pageTheme: pw.PageTheme(margin: const pw.EdgeInsets.all(32)),
        build: (context) => [
          buildHeaderSection(),
          buildSummarySection(
            approvedAmount,
            termMonths,
            apy,
            repaymentType,
            monthlyPayment,
            totalInterest,
            totalPaid,
            remainingBalance,
            currency,
          ),
          buildProgressSection(principalPaid, progress, currency),
          buildAmortizationSection(amortization, currency),
          buildTotalsSection(
            yearlyTotals,
            totalPayment,
            totalPrincipal,
            totalInterestCalc,
            currency,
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
