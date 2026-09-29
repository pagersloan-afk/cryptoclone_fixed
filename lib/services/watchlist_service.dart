import 'package:ecommerce_app/services/binance_portfolio_service.dart';

class WatchlistService {
  final BinancePortfolioService _priceService = BinancePortfolioService();

  Future<List<Map<String, dynamic>>> fetchWatchlistData() async {
    try {
      // Keep the existing watchlist assets.
      //
      // MATIC has transitioned to POL, so POL is used instead of
      // the old CoinGecko MATIC identifier.
      const assets = [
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

      final symbols = assets.map((asset) => asset['symbol']!).toList();

      final prices = await _priceService.fetchCurrentPrices(symbols);

      final List<Map<String, dynamic>> result = [];

      for (final asset in assets) {
        final symbol = asset['symbol']!;
        final price = prices[symbol] ?? 0.0;

        // Do not display an asset when Kraken could not return
        // a valid price.
        if (price <= 0) {
          continue;
        }

        double change = 0.0;

        // The current shared Kraken service exposes BTC's 24h
        // percentage change.
        if (symbol == 'BTC') {
          change = await _priceService.fetch24hChange() ?? 0.0;
        }

        result.add({
          'name': asset['name']!,
          'symbol': symbol,
          'price': price,
          'change': change,
          'image': asset['image']!,
        });
      }

      return result;
    } catch (e) {
      print('Error fetching Kraken watchlist data: $e');
      return [];
    }
  }
}
