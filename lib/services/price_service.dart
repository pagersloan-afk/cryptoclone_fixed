import 'package:ecommerce_app/services/binance_portfolio_service.dart';

/// Kraken-backed multi-asset price lookup.
///
/// Kept for compatibility with existing callers that still import this file.
/// No CoinGecko request is made here.
Future<Map<String, double>> fetchLivePrices(List<String> coins) async {
  if (coins.isEmpty) {
    return {};
  }

  final symbols = coins
      .map((coin) => coin.trim().toUpperCase())
      .where((coin) => coin.isNotEmpty)
      .toSet()
      .toList();

  if (symbols.isEmpty) {
    return {};
  }

  return BinancePortfolioService().fetchCurrentPrices(symbols);
}

double calculatePortfolioValue(
  Map<String, dynamic> holdings,
  Map<String, double> prices,
) {
  double total = 0.0;

  holdings.forEach((coin, amount) {
    final symbol = coin.trim().toUpperCase();
    final price = prices[symbol] ?? prices[coin] ?? 0.0;

    if (amount is num) {
      total += amount.toDouble() * price;
    }
  });

  return total;
}
