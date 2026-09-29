import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/models/portfolio_item.dart';
import 'package:ecommerce_app/presentation/home/widgets/portfolio_card.dart';
import 'package:ecommerce_app/services/binance_portfolio_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LivePortfolioCard extends StatefulWidget {
  final VoidCallback onDeposit;
  final VoidCallback onWithdraw;
  final void Function(PortfolioItem) onSend;
  final double changePercent;

  const LivePortfolioCard({
    super.key,
    required this.onDeposit,
    required this.onWithdraw,
    required this.onSend,
    required this.changePercent,
  });

  @override
  State<LivePortfolioCard> createState() => _LivePortfolioCardState();
}

class _LivePortfolioCardState extends State<LivePortfolioCard> {
  late Stream<List<PortfolioItem>> _portfolioStream;

  final BinancePortfolioService _priceService = BinancePortfolioService();

  @override
  void initState() {
    super.initState();
    _portfolioStream = _streamPortfolio();
  }

  Stream<List<PortfolioItem>> _streamPortfolio() async* {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) {
      throw Exception('User not logged in');
    }

    final holdingsStream = FirebaseFirestore.instance
        .collection('Users')
        .doc(userId)
        .collection('holdings')
        .snapshots();

    await for (final snapshot in holdingsStream) {
      try {
        if (snapshot.docs.isEmpty) {
          yield [];
          continue;
        }

        final symbols = <String>[];

        final holdings = snapshot.docs.map((doc) {
          final data = doc.data();

          final symbol = (data['symbol'] ?? '').toString().toUpperCase();

          final rawAmount = data['amount'];

          final amount = rawAmount is num
              ? rawAmount.toDouble()
              : double.tryParse(rawAmount?.toString() ?? '0') ?? 0.0;

          if (symbol.isNotEmpty && !symbols.contains(symbol)) {
            symbols.add(symbol);
          }

          return {'symbol': symbol, 'amount': amount};
        }).toList();

        if (symbols.isEmpty) {
          yield [];
          continue;
        }

        final priceMap = await _priceService.fetchCurrentPrices(symbols);

        double totalValue = 0.0;
        final List<PortfolioItem> items = [];

        for (final holding in holdings) {
          final symbol = holding['symbol'] as String;
          final amount = holding['amount'] as double;

          final price = priceMap[symbol] ?? 0.0;
          final value = amount * price;

          totalValue += value;

          items.add(
            PortfolioItem(
              name: symbol,
              symbol: symbol,
              amount: amount,
              value: value,
              percent: 0.0,
              logoUrl: '',
            ),
          );
        }

        final result = items.map((item) {
          final percent = totalValue > 0
              ? (item.value / totalValue) * 100
              : 0.0;

          return PortfolioItem(
            name: item.name,
            symbol: item.symbol,
            amount: item.amount,
            value: item.value,
            percent: percent,
            logoUrl: item.logoUrl,
          );
        }).toList();

        result.sort((a, b) => b.value.compareTo(a.value));

        print(
          '🏠 Home portfolio total: '
          '\$${totalValue.toStringAsFixed(2)}',
        );

        yield result;
      } catch (e) {
        print('❌ Error loading Home portfolio: $e');

        // Keep the Firestore stream alive if the price request fails.
        continue;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(symbol: '\$', decimalDigits: 2);

    return StreamBuilder<List<PortfolioItem>>(
      stream: _portfolioStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return PortfolioCard(
            balance: '0.00 USD',
            changePercent: widget.changePercent,
            onDeposit: widget.onDeposit,
            onWithdraw: widget.onWithdraw,
            onSend: (_) {},
            asset: PortfolioItem(
              name: 'Bitcoin',
              symbol: 'BTC',
              amount: 0.0,
              value: 0.0,
              percent: 0.0,
              logoUrl: 'https://cryptologos.cc/logos/bitcoin-btc-logo.png',
            ),
          );
        }

        final items = snapshot.data!;

        final totalValue = items.fold(0.0, (sum, item) => sum + item.value);

        final topAsset = items.first;

        return PortfolioCard(
          balance: '${formatter.format(totalValue)} USD',
          changePercent: widget.changePercent,
          onDeposit: widget.onDeposit,
          onWithdraw: widget.onWithdraw,
          onSend: widget.onSend,
          asset: topAsset,
        );
      },
    );
  }
}
