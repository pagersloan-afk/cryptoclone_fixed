import 'package:ecommerce_app/services/binance_portfolio_service.dart';

/// Kraken-backed single-asset price lookup.
///
/// Kept for compatibility with existing callers that still import this file.
/// No CoinGecko request is made here.
Future<double?> fetchLivePrice(String symbol) async {
  final normalized = symbol.trim().toUpperCase();

  if (normalized.isEmpty) {
    return null;
  }

  final prices = await BinancePortfolioService().fetchCurrentPrices([
    normalized,
  ]);

  return prices[normalized];
}
