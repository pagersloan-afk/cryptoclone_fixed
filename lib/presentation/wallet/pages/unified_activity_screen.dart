import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/services/exchange_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UnifiedActivityScreen extends StatefulWidget {
  final String userId;

  const UnifiedActivityScreen({super.key, required this.userId});

  @override
  State<UnifiedActivityScreen> createState() => _UnifiedActivityScreenState();
}

class _UnifiedActivityScreenState extends State<UnifiedActivityScreen> {
  late Future<List<Map<String, dynamic>>> _allActivity;
  late Stream<QuerySnapshot> _exchangeStream;
  late Stream<QuerySnapshot> _transactionStream;

  final NumberFormat _usdFormat = NumberFormat.currency(
    locale: 'en_US',
    symbol: '\$',
    decimalDigits: 2,
  );

  @override
  void initState() {
    super.initState();
    _initializeActivity();
  }

  void _initializeActivity() {
    _allActivity = ExchangeService.getUnifiedActivity(widget.userId);
    _exchangeStream = ExchangeService.getExchangeHistory(widget.userId);
    _transactionStream = ExchangeService.getTransactionHistory(widget.userId);
  }

  void _retryAllActivity() {
    setState(() {
      _initializeActivity();
    });
  }

  double _asDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0.0;
  }

  DateTime _asDateTime(dynamic value) {
    if (value is Timestamp) return value.toDate().toLocal();
    if (value is DateTime) return value.toLocal();
    if (value is String) {
      return DateTime.tryParse(value)?.toLocal() ?? DateTime.now();
    }
    return DateTime.now();
  }

  String _formatDate(dynamic value) {
    if (value == null) return 'Date unavailable';

    final date = _asDateTime(value);
    return DateFormat('MMM d, yyyy • h:mm a').format(date);
  }

  String _formatAmount(dynamic value) {
    return _usdFormat.format(_asDouble(value));
  }

  String _stringValue(dynamic value, {String fallback = ''}) {
    if (value == null) return fallback;
    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D0E1C),
        appBar: AppBar(
          title: const Text('Activity Feed'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: 'Refresh activity',
              onPressed: _retryAllActivity,
              icon: const Icon(Icons.refresh),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Swaps & Deposits'),
              Tab(text: 'Transfers'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildAllTab(),
            _buildStreamTab(_exchangeStream, 'exchange'),
            _buildStreamTab(_transactionStream, 'transaction'),
          ],
        ),
      ),
    );
  }

  Widget _buildAllTab() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _allActivity,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildError('Could not load activity', snapshot.error);
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final activities = snapshot.data ?? [];

        if (activities.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: activities.length,
          itemBuilder: (context, index) {
            final data = activities[index];

            final source = _stringValue(data['source']);
            final amount = _formatAmount(data['amount']);
            final timestamp = _asDateTime(data['timestamp']);

            String title;

            if (source == 'exchange') {
              final from = _stringValue(data['from']);
              final received = _stringValue(data['received']);
              final to = _stringValue(data['to']);

              title = '$amount $from → $received $to';
            } else {
              final type = _stringValue(data['type']).toLowerCase();

              if (type == 'send') {
                final recipient = _stringValue(
                  data['recipient'],
                  fallback: 'recipient',
                );
                title = 'Sent $amount to $recipient';
              } else if (type == 'deposit') {
                title = 'Deposited $amount';
              } else {
                title = 'Transaction: $amount';
              }
            }

            return _buildCard(title, source, timestamp);
          },
        );
      },
    );
  }

  Widget _buildStreamTab(Stream<QuerySnapshot> stream, String source) {
    return StreamBuilder<QuerySnapshot>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildError('Could not load $source history', snapshot.error);
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;

            final amount = _formatAmount(data['amount']);
            final timestamp = _asDateTime(data['timestamp']);

            String title;

            if (source == 'exchange') {
              final from = _stringValue(data['from']);
              final received = _stringValue(data['received']);
              final to = _stringValue(data['to']);

              title = '$amount $from → $received $to';
            } else {
              final type = _stringValue(data['type']).toLowerCase();

              if (type == 'send') {
                final recipient = _stringValue(
                  data['recipient'],
                  fallback: 'recipient',
                );
                title = 'Sent $amount to $recipient';
              } else if (type == 'deposit') {
                title = 'Deposited $amount';
              } else {
                title = 'Transaction: $amount';
              }
            }

            return _buildCard(title, source, timestamp);
          },
        );
      },
    );
  }

  Widget _buildError(String heading, Object? error) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: Colors.redAccent, size: 42),
            const SizedBox(height: 12),
            Text(
              heading,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error?.toString() ?? 'An unknown error occurred.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _retryAllActivity,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Text('No activity found', style: TextStyle(color: Colors.white70)),
    );
  }

  Widget _buildCard(String title, String source, DateTime timestamp) {
    final sourceLabel = source.isEmpty ? 'ACTIVITY' : source.toUpperCase();

    return Card(
      color: const Color(0xFF1D1E33),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          source == 'exchange' ? Icons.currency_exchange : Icons.swap_horiz,
          color: Colors.white70,
        ),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        subtitle: Text(
          '$sourceLabel | ${_formatDate(timestamp)}',
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
