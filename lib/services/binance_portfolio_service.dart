import 'dart:convert';
import 'package:http/http.dart' as http;

class BinancePortfolioService {
  Future<Map<String, double>> fetchCurrentPrices(List<String> symbols) async {
    final Map<String, double> prices = {};
    const baseUrl = 'https://api.kraken.com/0/public/Ticker';

    for (final symbol in symbols) {
      final normalized = symbol.trim().toUpperCase();
      final pair = _krakenPair(normalized);

      if (pair == null) {
        print('⚠️ No Kraken USD pair configured for $normalized');
        prices[normalized] = 0.0;
        continue;
      }

      try {
        final url = Uri.parse('$baseUrl?pair=$pair');
        print('🔍 Fetching $normalized price from Kraken: $url');

        final response = await http
            .get(url)
            .timeout(const Duration(seconds: 10));

        print('📡 Kraken status for $normalized: ${response.statusCode}');

        if (response.statusCode != 200) {
          print('❌ Failed to fetch $normalized price: ${response.statusCode}');
          prices[normalized] = 0.0;
          continue;
        }

        final decoded = jsonDecode(response.body);

        if (decoded is! Map<String, dynamic>) {
          prices[normalized] = 0.0;
          continue;
        }

        final error = decoded['error'];
        if (error is List && error.isNotEmpty) {
          print('❌ Kraken error for $normalized: $error');
          prices[normalized] = 0.0;
          continue;
        }

        final result = decoded['result'];
        if (result is! Map || result.isEmpty) {
          prices[normalized] = 0.0;
          continue;
        }

        final ticker = result.values.first;
        if (ticker is! Map) {
          prices[normalized] = 0.0;
          continue;
        }

        final close = ticker['c'];
        if (close is! List || close.isEmpty) {
          prices[normalized] = 0.0;
          continue;
        }

        final price = double.tryParse(close.first.toString());

        if (price == null) {
          prices[normalized] = 0.0;
          continue;
        }

        prices[normalized] = price;
        print('💰 $normalized price: \$${price.toStringAsFixed(2)}');
      } catch (e) {
        print('❌ Error fetching $normalized price from Kraken: $e');
        prices[normalized] = 0.0;
      }
    }

    print('💵 Portfolio prices: $prices');
    return prices;
  }

  Future<double?> fetch24hChange() async {
    const url = 'https://api.kraken.com/0/public/Ticker?pair=XBTUSD';

    print('🔍 Fetching BTC 24h change from Kraken: $url');

    try {
      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      print('📡 Kraken BTC status: ${response.statusCode}');

      if (response.statusCode != 200) {
        return null;
      }

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) return null;

      final error = decoded['error'];
      if (error is List && error.isNotEmpty) return null;

      final result = decoded['result'];
      if (result is! Map || result.isEmpty) return null;

      final ticker = result.values.first;
      if (ticker is! Map) return null;

      final open = double.tryParse(ticker['o']?.toString() ?? '');
      final closeList = ticker['c'];

      if (open == null ||
          open == 0 ||
          closeList is! List ||
          closeList.isEmpty) {
        return null;
      }

      final close = double.tryParse(closeList.first.toString());
      if (close == null) return null;

      final change = ((close - open) / open) * 100;

      print('📈 BTC 24h change: ${change.toStringAsFixed(2)}%');
      return change;
    } catch (e) {
      print('❌ Error fetching BTC 24h change from Kraken: $e');
      return null;
    }
  }

  /// Prices-screen data.
  ///
  /// The displayed price and 24h change come from Kraken.
  /// Coin logos are only visual metadata and are not used for pricing.
  Future<List<Map<String, dynamic>>> fetchTopCoins() async {
    const assets = [
      {
        'symbol': 'BTC',
        'name': 'Bitcoin',
        'id': 'bitcoin',
        'logo': 'https://assets.coingecko.com/coins/images/1/large/bitcoin.png',
      },
      {
        'symbol': 'ETH',
        'name': 'Ethereum',
        'id': 'ethereum',
        'logo':
            'https://assets.coingecko.com/coins/images/279/large/ethereum.png',
      },
      {
        'symbol': 'SOL',
        'name': 'Solana',
        'id': 'solana',
        'logo':
            'https://assets.coingecko.com/coins/images/4128/large/solana.png',
      },
      {
        'symbol': 'XRP',
        'name': 'XRP',
        'id': 'ripple',
        'logo':
            'https://assets.coingecko.com/coins/images/44/large/xrp-symbol-white-128.png',
      },
      {
        'symbol': 'DOGE',
        'name': 'Dogecoin',
        'id': 'dogecoin',
        'logo':
            'https://assets.coingecko.com/coins/images/5/large/dogecoin.png',
      },
      {
        'symbol': 'ADA',
        'name': 'Cardano',
        'id': 'cardano',
        'logo':
            'https://assets.coingecko.com/coins/images/975/large/cardano.png',
      },
      {
        'symbol': 'AVAX',
        'name': 'Avalanche',
        'id': 'avalanche-2',
        'logo':
            'https://assets.coingecko.com/coins/images/12559/large/Avalanche_Circle_RedWhite_Trans.png',
      },
      {
        'symbol': 'DOT',
        'name': 'Polkadot',
        'id': 'polkadot',
        'logo':
            'https://assets.coingecko.com/coins/images/12171/large/polkadot.png',
      },
      {
        'symbol': 'LINK',
        'name': 'Chainlink',
        'id': 'chainlink',
        'logo':
            'https://assets.coingecko.com/coins/images/877/large/chainlink-new-logo.png',
      },
      {
        'symbol': 'LTC',
        'name': 'Litecoin',
        'id': 'litecoin',
        'logo':
            'https://assets.coingecko.com/coins/images/2/large/litecoin.png',
      },
    ];

    final symbols = assets.map((coin) => coin['symbol'] as String).toList();

    final prices = await fetchCurrentPrices(symbols);

    final results = <Map<String, dynamic>>[];

    for (final coin in assets) {
      final symbol = coin['symbol'] as String;
      final price = prices[symbol] ?? 0.0;

      final change = await _fetch24hChangeForSymbol(symbol);

      results.add({...coin, 'price': price, 'change': change ?? 0.0});
    }

    return results;
  }

  Future<double?> _fetch24hChangeForSymbol(String symbol) async {
    final pair = _krakenPair(symbol);

    if (pair == null) {
      return null;
    }

    try {
      final response = await http
          .get(Uri.parse('https://api.kraken.com/0/public/Ticker?pair=$pair'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) return null;

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) return null;

      final error = decoded['error'];
      if (error is List && error.isNotEmpty) return null;

      final result = decoded['result'];
      if (result is! Map || result.isEmpty) return null;

      final ticker = result.values.first;
      if (ticker is! Map) return null;

      final open = double.tryParse(ticker['o']?.toString() ?? '');
      final closeList = ticker['c'];

      if (open == null ||
          open == 0 ||
          closeList is! List ||
          closeList.isEmpty) {
        return null;
      }

      final close = double.tryParse(closeList.first.toString());
      if (close == null) return null;

      return ((close - open) / open) * 100;
    } catch (e) {
      print('❌ Error fetching $symbol 24h change from Kraken: $e');
      return null;
    }
  }

  String? _krakenPair(String symbol) {
    switch (symbol) {
      case 'BTC':
        return 'XBTUSD';
      case 'ETH':
        return 'ETHUSD';
      case 'USDT':
        return 'USDTUSD';
      case 'USDC':
        return 'USDCUSD';
      case 'SOL':
        return 'SOLUSD';
      case 'XRP':
        return 'XRPUSD';
      case 'ADA':
        return 'ADAUSD';
      case 'DOGE':
        return 'DOGEUSD';
      case 'DOT':
        return 'DOTUSD';
      case 'LINK':
        return 'LINKUSD';
      case 'LTC':
        return 'LTCUSD';
      case 'BCH':
        return 'BCHUSD';
      case 'AVAX':
        return 'AVAXUSD';
      case 'ATOM':
        return 'ATOMUSD';
      case 'TRX':
        return 'TRXUSD';
      case 'BNB':
        return 'BNBUSD';
      case 'POL':
        return 'POLUSD';
      default:
        return null;
    }
  }

  Future<Map<String, String>> fetchCoinLogos() async {
    // Logos are visual metadata only. This method is intentionally separate
    // from all price fetching and does not affect portfolio valuation.
    final url = Uri.parse(
      'https://api.coingecko.com/api/v3/coins/markets'
      '?vs_currency=usd'
      '&order=market_cap_desc'
      '&per_page=100'
      '&page=1'
      '&sparkline=false',
    );

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        return {};
      }

      final List data = jsonDecode(response.body);

      return {
        for (final coin in data)
          coin['symbol'].toString().toUpperCase(): coin['image'] ?? '',
      };
    } catch (e) {
      print('❌ Error fetching coin logos: $e');
      return {};
    }
  }
}
