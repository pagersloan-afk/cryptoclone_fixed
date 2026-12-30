import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionsCard extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;

  const TransactionsCard({super.key, required this.transactions});

  double _amount(dynamic value) {
    if (value is num) return value.toDouble();
    if (value == null) return 0;
    final cleaned = value.toString().replaceAll(',', '').replaceAll('\$', '').trim();
    return double.tryParse(cleaned) ?? 0;
  }

  DateTime? _date(dynamic value) {
    if (value is Timestamp) return value.toDate().toLocal();
    if (value is DateTime) return value.toLocal();
    if (value is String) return DateTime.tryParse(value)?.toLocal();
    return null;
  }

  String _title(Map<String, dynamic> txn) {
    final label = (txn['label'] ?? '').toString().trim();
    if (label.isNotEmpty) return label;

    final type = (txn['type'] ?? 'Transaction').toString().trim();
    final recipient = (txn['recipient'] ?? '').toString().trim();
    if (type.toLowerCase() == 'send' && recipient.isNotEmpty) {
      return 'Transfer to $recipient';
    }
    return type.isEmpty ? 'Transaction' : '${type[0].toUpperCase()}${type.substring(1)}';
  }

  IconData _icon(String type) {
    switch (type.toLowerCase()) {
      case 'deposit':
        return Icons.south_west_rounded;
      case 'send':
      case 'transfer':
        return Icons.north_east_rounded;
      case 'withdrawal':
      case 'withdraw':
        return Icons.call_made_rounded;
      case 'investment':
        return Icons.trending_up_rounded;
      case 'return':
      case 'yield':
        return Icons.account_balance_wallet_outlined;
      default:
        return Icons.receipt_long_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
    final recent = [...transactions]
      ..sort((a, b) {
        final aDate = _date(a['timestamp']);
        final bDate = _date(b['timestamp']);
        if (aDate == null && bDate == null) return 0;
        if (aDate == null) return 1;
        if (bDate == null) return -1;
        return bDate.compareTo(aDate);
      });
    final visible = recent.take(5).toList();

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: _luxuryCard(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recent Transactions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              Text(
                '${visible.length} ${visible.length == 1 ? 'item' : 'items'}',
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.receipt_long_outlined, color: Colors.white38),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Your completed deposits and transfers will appear here.',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                ],
              ),
            )
          else
            ...visible.map((txn) {
              final type = (txn['type'] ?? 'transaction').toString();
              final amount = _amount(txn['amount']);
              final rawAmount = (txn['amount'] ?? '').toString().trim();
              final isNegative = rawAmount.startsWith('-') || type.toLowerCase() == 'send' ||
                  type.toLowerCase() == 'withdraw' || type.toLowerCase() == 'withdrawal';
              final date = _date(txn['timestamp']) ??
                  _date(txn['date']);
              final status = (txn['status'] ?? '').toString().trim();

              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.035),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: Colors.white.withOpacity(0.045)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.tealAccent.withOpacity(0.10),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(_icon(type), color: Colors.tealAccent, size: 19),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _title(txn),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            [
                              date == null
                                  ? 'Date pending'
                                  : DateFormat('MMM d, yyyy • h:mm a').format(date),
                              if (status.isNotEmpty) status,
                            ].join('  ·  '),
                            style: const TextStyle(color: Colors.white54, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${isNegative ? '−' : (rawAmount.startsWith('+') ? '+' : '')}${currency.format(amount.abs())}',
                      style: TextStyle(
                        color: isNegative ? Colors.redAccent.shade100 : Colors.tealAccent,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  BoxDecoration _luxuryCard() {
    return BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0A0F29), Color(0xFF0D122F)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.tealAccent.withOpacity(0.10),
          blurRadius: 25,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
