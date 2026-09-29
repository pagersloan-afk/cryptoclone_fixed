import 'package:flutter/material.dart';
import 'package:ecommerce_app/services/binance_portfolio_service.dart';
import 'package:ecommerce_app/presentation/prices/coin_detail_screen.dart';

class PricesScreen extends StatefulWidget {
  const PricesScreen({super.key});

  @override
  State<PricesScreen> createState() => _PricesScreenState();
}

class _PricesScreenState extends State<PricesScreen> {
  late Future<List<Map<String, dynamic>>> _coinList;

  @override
  void initState() {
    super.initState();
    _coinList = BinancePortfolioService().fetchTopCoins();
  }

  Future<void> _refresh() async {
    setState(() {
      _coinList = BinancePortfolioService().fetchTopCoins();
    });
    await _coinList;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0E1C),
      appBar: AppBar(
        title: const Text('Prices'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth > 700;

          return FutureBuilder<List<Map<String, dynamic>>>(
            future: _coinList,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting &&
                  !snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Unable to load prices',
                    style: const TextStyle(color: Colors.white70),
                  ),
                );
              }

              final coins = snapshot.data ?? [];

              if (coins.isEmpty) {
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(height: 200),
                      Center(
                        child: Text(
                          'No prices available',
                          style: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _refresh,
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: isDesktop ? 600 : double.infinity,
                    ),
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: coins.length,
                      itemBuilder: (_, index) {
                        final coin = coins[index];

                        final change = coin['change'];
                        final changeValue = change is num
                            ? change.toDouble()
                            : 0.0;

                        final changeColor = changeValue >= 0
                            ? Colors.green
                            : Colors.red;

                        return GestureDetector(
                          onTap: () {
                            final coinId = coin['id'];

                            if (coinId is String && coinId.isNotEmpty) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      CoinDetailScreen(coinId: coinId),
                                ),
                              );
                            } else {
                              debugPrint('Invalid coin ID: $coinId');
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Unable to load coin details'),
                                  backgroundColor: Colors.redAccent,
                                ),
                              );
                            }
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1D1E33),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                if (coin['logo'] is String &&
                                    (coin['logo'] as String).isNotEmpty)
                                  Image.network(
                                    coin['logo'] as String,
                                    width: 32,
                                    height: 32,
                                    errorBuilder: (_, __, ___) => const Icon(
                                      Icons.currency_bitcoin,
                                      color: Colors.white54,
                                      size: 32,
                                    ),
                                  )
                                else
                                  const Icon(
                                    Icons.currency_bitcoin,
                                    color: Colors.white54,
                                    size: 32,
                                  ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${coin['symbol'] ?? ''} - ${coin['name'] ?? ''}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        coin['price'] is num
                                            ? '\$${(coin['price'] as num).toDouble().toStringAsFixed(2)}'
                                            : 'Price unavailable',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  change is num
                                      ? '${changeValue >= 0 ? '+' : ''}${changeValue.toStringAsFixed(2)}%'
                                      : '--',
                                  style: TextStyle(color: changeColor),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
