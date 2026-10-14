import 'package:flutter/material.dart';
import 'package:ecommerce_app/services/binance_portfolio_service.dart';
import 'package:shimmer/shimmer.dart';

// Export state for GlobalKey usage
typedef MarketTrendsState = _MarketTrendsState;

class MarketTrends extends StatefulWidget {
  const MarketTrends({super.key});

  @override
  State<MarketTrends> createState() => _MarketTrendsState();
}

class _MarketTrendsState extends State<MarketTrends> {
  // Public method for parent refresh
  Future<void> refreshCoins() => _refreshCoins();

  final BinancePortfolioService _priceService = BinancePortfolioService();

  late Future<List<Map<String, dynamic>>> _futureCoins;

  // Keep the same market-mover concept while using Kraken.
  //
  // These are the assets previously displayed by the old market service.
  // MATIC has transitioned to POL, so POL is used for the current asset.
  static const List<Map<String, String>> _marketAssets = [
    {
      'name': 'Bitcoin',
      'symbol': 'BTC',
      'image':
          'https://raw.githubusercontent.com/spothq/cryptocurrency-icons/master/128/color/btc.png',
    },
    {
      'name': 'Ethereum',
      'symbol': 'ETH',
      'image':
          'https://raw.githubusercontent.com/spothq/cryptocurrency-icons/master/128/color/eth.png',
    },
    {
      'name': 'Solana',
      'symbol': 'SOL',
      'image':
          'https://raw.githubusercontent.com/spothq/cryptocurrency-icons/master/128/color/sol.png',
    },
    {
      'name': 'Polygon',
      'symbol': 'POL',
      'image':
          'https://raw.githubusercontent.com/spothq/cryptocurrency-icons/master/128/color/pol.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    _futureCoins = _loadMarketCoins();
  }

  Future<List<Map<String, dynamic>>> _loadMarketCoins() async {
    try {
      final symbols = _marketAssets.map((asset) => asset['symbol']!).toList();

      final prices = await _priceService.fetchCurrentPrices(symbols);

      // Use the same public Kraken 24h implementation for every asset.
      final changes = await Future.wait(
        symbols.map((symbol) => _priceService.fetch24hChangeForSymbol(symbol)),
      );

      final List<Map<String, dynamic>> coins = [];

      for (var i = 0; i < _marketAssets.length; i++) {
        final asset = _marketAssets[i];
        final symbol = asset['symbol']!;
        final price = prices[symbol] ?? 0.0;
        final change = changes[i] ?? 0.0;

        // Only include assets for which Kraken returned a valid price.
        if (price <= 0) {
          continue;
        }

        coins.add({
          'name': asset['name']!,
          'symbol': symbol,
          'price': price,
          'change': change,
          'image': asset['image']!,
        });
      }

      return coins;
    } catch (e) {
      debugPrint('Error loading Kraken market movers: $e');
      return [];
    }
  }

  Future<void> _refreshCoins() async {
    if (!mounted) return;

    setState(() {
      _futureCoins = _loadMarketCoins();
    });

    await _futureCoins;
  }

  Widget _marketShimmerItem() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade800,
      highlightColor: Colors.grey.shade600,
      child: Container(
        width: 120,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 32, height: 32, color: Colors.black),
            const SizedBox(height: 8),
            Container(width: 40, height: 12, color: Colors.black),
            const SizedBox(height: 4),
            Container(width: 60, height: 12, color: Colors.black),
            const SizedBox(height: 4),
            Container(width: 40, height: 12, color: Colors.black),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📈 Market Movers',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          RefreshIndicator(
            onRefresh: _refreshCoins,
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _futureCoins,
              builder: (context, snapshot) {
                final isLoading =
                    snapshot.connectionState == ConnectionState.waiting;

                final hasError =
                    snapshot.hasError ||
                    !snapshot.hasData ||
                    snapshot.data!.isEmpty;

                if (isLoading || hasError) {
                  return SizedBox(
                    height: 130,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 3,
                      itemBuilder: (_, _) => _marketShimmerItem(),
                    ),
                  );
                }

                final coins = snapshot.data!;

                return SizedBox(
                  height: 130,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: coins.length,
                    itemBuilder: (context, index) {
                      final coin = coins[index];

                      final change =
                          (coin['change'] as num?)?.toDouble() ?? 0.0;

                      final isUp = change >= 0;

                      return Container(
                        width: 120,
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.network(
                              coin['image'] as String,
                              width: 32,
                              height: 32,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.currency_bitcoin,
                                size: 32,
                                color: Colors.white70,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              coin['symbol'].toString().toUpperCase(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '\$${(coin['price'] as num).toStringAsFixed(2)}',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            Text(
                              '${change.toStringAsFixed(2)}%',
                              style: TextStyle(
                                color: isUp
                                    ? Colors.greenAccent
                                    : Colors.redAccent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
