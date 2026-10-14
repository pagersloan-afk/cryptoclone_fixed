import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/services/exchange_service.dart';
import 'package:flutter/material.dart';

class ExchangeHistoryScreen extends StatelessWidget {
  final String userId;
  const ExchangeHistoryScreen({super.key, required this.userId});

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
      case 'approved':
        return Colors.greenAccent;
      case 'rejected':
      case 'failed':
        return Colors.redAccent;
      default:
        return Colors.orangeAccent;
    }
  }

  String _statusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
      case 'approved':
        return 'Completed';
      case 'rejected':
        return 'Unable to complete';
      case 'failed':
        return 'Failed';
      default:
        return 'Processing';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0E1C),
      appBar: AppBar(title: const Text('Transaction History'), backgroundColor: Colors.transparent, elevation: 0, centerTitle: true),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Send transfers', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance.collection('sendRequests')
              .where('userId', isEqualTo: userId)
              .orderBy('timestamp', descending: true).snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Could not load send history: ${snapshot.error}', style: const TextStyle(color: Colors.redAccent));
            if (snapshot.connectionState == ConnectionState.waiting) return const Padding(padding: EdgeInsets.all(20), child: Center(child: CircularProgressIndicator()));
            final docs = snapshot.data?.docs ?? [];
            if (docs.isEmpty) return const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Text('No send transfers yet.', style: TextStyle(color: Colors.white70)));
            return Column(children: docs.map((doc) {
              final data = doc.data();
              final status = (data['status'] ?? 'pending').toString();
              final symbol = (data['symbol'] ?? '').toString().toUpperCase();
              final recipient = (data['recipient'] ?? '').toString();
              final usd = (data['amount'] as num?)?.toDouble() ?? 0;
              final coins = (data['coinAmount'] as num?)?.toDouble() ?? 0;
              final timestamp = data['timestamp'];
              final date = timestamp is Timestamp ? timestamp.toDate().toLocal().toString() : 'Submitted just now';
              return Card(
                color: const Color(0xFF1D1E33),
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: Icon(status == 'completed' ? Icons.check_circle : status == 'rejected' ? Icons.cancel_outlined : Icons.hourglass_top, color: _statusColor(status)),
                  title: Text('Send \$${usd.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                  subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('${coins.toStringAsFixed(8)} $symbol', style: const TextStyle(color: Colors.white70)),
                    Text('To: $recipient', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white54)),
                    Text(date, style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  ])),
                  trailing: Text(_statusLabel(status), style: TextStyle(color: _statusColor(status), fontSize: 12, fontWeight: FontWeight.w600)),
                  isThreeLine: true,
                ),
              );
            }).toList());
          },
        ),
        const SizedBox(height: 20),
        const Divider(color: Colors.white12),
        const SizedBox(height: 8),
        const Text('Exchanges', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        StreamBuilder<QuerySnapshot>(
          stream: ExchangeService.getExchangeHistory(userId),
          builder: (context, snapshot) {
            if (snapshot.hasError) return Text('Could not load exchange history: ${snapshot.error}', style: const TextStyle(color: Colors.redAccent));
            if (snapshot.connectionState == ConnectionState.waiting) return const Padding(padding: EdgeInsets.all(20), child: Center(child: CircularProgressIndicator()));
            final transactions = snapshot.data?.docs ?? [];
            if (transactions.isEmpty) return const Padding(padding: EdgeInsets.symmetric(vertical: 16), child: Text('No exchange transactions yet.', style: TextStyle(color: Colors.white70)));
            return Column(children: transactions.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              final timestampValue = data['timestamp'];
              final timestamp = timestampValue is Timestamp ? timestampValue.toDate().toLocal().toString() : 'Date unavailable';
              final type = data['type'];
              return Card(
                color: const Color(0xFF1D1E33),
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  title: Text(type == 'send' ? 'Sent \$${data['amount']} to ${data['recipient']}' : '${data['amount']} ${data['from']} → ${data['received']} ${data['to']}', style: const TextStyle(color: Colors.white)),
                  subtitle: Text(type == 'send' ? timestamp : 'Rate: ${data['rate']} | $timestamp', style: const TextStyle(color: Colors.white70)),
                ),
              );
            }).toList());
          },
        ),
      ]),
    );
  }
}
