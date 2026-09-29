import 'package:ecommerce_app/core/configs/theme/app_colors.dart';
import 'package:ecommerce_app/models/portfolio_item.dart';
import 'package:ecommerce_app/presentation/home/widgets/deposit_sheet.dart';
import 'package:ecommerce_app/presentation/prices/coin_detail_screen.dart';
import 'package:ecommerce_app/services/binance_portfolio_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  late Future<List<PortfolioItem>> _portfolioFuture;
  late Future<Map<String, dynamic>> _ibmFuture;

  final NumberFormat currencyFormatter = NumberFormat.currency(
    symbol: '\$',
    decimalDigits: 2,
  );

  double _changePercent = 0.0;

  final BinancePortfolioService _priceService = BinancePortfolioService();

  final Map<String, String> coinIds = {
    'BTC': 'bitcoin',
    'ETH': 'ethereum',
    'XRP': 'ripple',
    'ADA': 'cardano',
    'LINK': 'chainlink',
    'SOL': 'solana',
    'USDC': 'usd-coin',
    'STETH': 'staked-ether',
    'DOGE': 'dogecoin',
    'BNB': 'binancecoin',
    'DOT': 'polkadot',
    'MATIC': 'matic-network',
    'AVAX': 'avalanche-2',
    'TRX': 'tron',
    'SHIB': 'shiba-inu',
    'DAI': 'dai',
    'ATOM': 'cosmos',
    'UNI': 'uniswap',
    'LTC': 'litecoin',
    'XLM': 'stellar',
    'APT': 'aptos',
    'ARB': 'arbitrum',
    'OP': 'optimism',
    'NEAR': 'near',
    'INJ': 'injective',
    'PEPE': 'pepe',
    'TUSD': 'true-usd',
    'WBTC': 'wrapped-bitcoin',
    'SUI': 'sui',
    'RNDR': 'render-token',
    'IMX': 'immutable-x',
    'GRT': 'the-graph',
    'AAVE': 'aave',
    'SNX': 'synthetix-network-token',
    'CRV': 'curve-dao-token',
    '1INCH': '1inch',
    'BUSD': 'binance-usd',
    'FLR': 'flare',
    'LDO': 'lido-dao',
    'KAVA': 'kava',
    'RPL': 'rocket-pool',
    'BAL': 'balancer',
    'COMP': 'compound',
    'MKR': 'maker',
    'ENJ': 'enjincoin',
    'CHZ': 'chiliz',
    'SAND': 'the-sandbox',
    'AXS': 'axie-infinity',
    'GMT': 'stepn',
    'DYDX': 'dydx',
    'YFI': 'yearn-finance',
    'ZEC': 'zcash',
    'EOS': 'eos',
    'XMR': 'monero',
    'ZRX': '0x',
    'BAT': 'basic-attention-token',
    'SKL': 'skale',
    'ALGO': 'algorand',
    'NEXO': 'nexo',
    'CEL': 'celsius-network',
    'FTM': 'fantom',
    'GALA': 'gala',
    'MINA': 'mina-protocol',
    'RUNE': 'thorchain',
    'ANKR': 'ankr',
    'KSM': 'kusama',
    'QTUM': 'qtum',
    'OMG': 'omisego',
    'ICX': 'icon',
    'ONT': 'ontology',
    'ZEN': 'horizen',
    'SC': 'siacoin',
    'BTT': 'bittorrent',
    'WIN': 'wink',
  };

  @override
  void initState() {
    super.initState();

    _portfolioFuture = _loadPortfolio();
    _ibmFuture = _loadIbmWallet();

    // Load the real 24h change from Kraken.
    _loadChangePercent();
  }

  Future<void> _loadChangePercent() async {
    try {
      final change = await _priceService.fetch24hChange();

      if (!mounted) return;

      setState(() {
        _changePercent = change ?? 0.0;
      });

      debugPrint(
        '📊 Portfolio screen Kraken 24h change: '
        '${_changePercent.toStringAsFixed(4)}%',
      );
    } catch (e) {
      debugPrint('❌ Portfolio screen 24h change error: $e');

      if (!mounted) return;

      setState(() {
        _changePercent = 0.0;
      });
    }
  }

  Future<Map<String, dynamic>> _loadIbmWallet() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) {
      throw Exception('User not logged in');
    }

    final doc = await FirebaseFirestore.instance
        .collection('Users')
        .doc(userId)
        .get();

    final data = doc.data() ?? {};

    print('IBM RAW DATA FOR $userId: $data');

    final rawBalance = data['ibmWalletBalance'];
    final rawRequired = data['ibmRequiredBalance'];

    final balance = rawBalance is num
        ? rawBalance.toDouble()
        : double.tryParse(rawBalance?.toString() ?? '0') ?? 0.0;

    final required = rawRequired is num
        ? rawRequired.toDouble()
        : double.tryParse(rawRequired?.toString() ?? '0') ?? 0.0;

    final status = data['ibmStatus']?.toString() ?? 'Pending';

    print(
      'IBM PARSED -> '
      'balance=$balance, '
      'required=$required, '
      'status=$status',
    );

    return {'balance': balance, 'required': required, 'status': status};
  }

  Future<List<PortfolioItem>> _loadPortfolio() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) {
      throw Exception('User not logged in');
    }

    final holdingsSnapshot = await FirebaseFirestore.instance
        .collection('Users')
        .doc(userId)
        .collection('holdings')
        .get();

    if (holdingsSnapshot.docs.isEmpty) {
      print('Portfolio holdings: none');
      return [];
    }

    final holdings = <Map<String, dynamic>>[];

    final symbols = <String>[];

    for (final doc in holdingsSnapshot.docs) {
      final data = doc.data();

      final symbol = (data['symbol'] ?? '').toString().trim().toUpperCase();

      if (symbol.isEmpty) {
        continue;
      }

      final rawAmount = data['amount'];

      final amount = rawAmount is num
          ? rawAmount.toDouble()
          : double.tryParse(rawAmount?.toString() ?? '0') ?? 0.0;

      holdings.add({'symbol': symbol, 'amount': amount});

      if (!symbols.contains(symbol)) {
        symbols.add(symbol);
      }
    }

    if (symbols.isEmpty) {
      print('Portfolio holdings contained no valid symbols.');
      return [];
    }

    print('Portfolio symbols: $symbols');

    Map<String, double> priceMap = {};

    try {
      priceMap = await _priceService.fetchCurrentPrices(symbols);

      print('Portfolio price map: $priceMap');
    } catch (e) {
      print('❌ Portfolio price fetch failed: $e');

      priceMap = {};
    }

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

    final List<PortfolioItem> finalItems = items.map((item) {
      final percent = totalValue > 0 ? (item.value / totalValue) * 100 : 0.0;

      return PortfolioItem(
        name: item.name,
        symbol: item.symbol,
        amount: item.amount,
        value: item.value,
        percent: percent,
        logoUrl: item.logoUrl,
      );
    }).toList();

    finalItems.sort((a, b) => b.value.compareTo(a.value));

    print(
      '💼 Portfolio screen total: '
      '\$${totalValue.toStringAsFixed(2)}',
    );

    return finalItems;
  }

  void _openDepositSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const DepositSheet(),
    );
  }

  void _navigateToCoinDetail(String symbol) {
    final coinId = coinIds[symbol.toUpperCase()] ?? symbol.toLowerCase();

    HapticFeedback.selectionClick();

    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => CoinDetailScreen(coinId: coinId),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return Colors.greenAccent;

      case 'pending':
        return Colors.yellowAccent;

      case 'locked':
      case 'failed':
        return Colors.redAccent;

      default:
        return Colors.white70;
    }
  }

  Widget _buildPortfolioError(Object? error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: Colors.redAccent, size: 42),
            const SizedBox(height: 12),
            const Text(
              'Unable to load portfolio',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error?.toString() ?? 'Unknown error',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white54, fontSize: 13),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _portfolioFuture = _loadPortfolio();

                  _ibmFuture = _loadIbmWallet();
                });

                _loadChangePercent();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIbmError(Object? error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.account_balance_wallet_outlined,
              color: Colors.redAccent,
              size: 42,
            ),
            const SizedBox(height: 12),
            const Text(
              'Unable to load IBM Wallet',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error?.toString() ?? 'Unknown error',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white54, fontSize: 13),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _ibmFuture = _loadIbmWallet();
                });
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('💼 Portfolio'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_balance_wallet,
              color: AppColors.text,
            ),
            tooltip: 'Deposit',
            onPressed: _openDepositSheet,
          ),
        ],
      ),
      body: FutureBuilder<List<PortfolioItem>>(
        future: _portfolioFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _buildPortfolioError(snapshot.error);
          }

          final items = snapshot.data ?? [];

          final totalValue = items.fold(0.0, (sum, item) => sum + item.value);

          return FutureBuilder<Map<String, dynamic>>(
            future: _ibmFuture,
            builder: (context, ibmSnap) {
              if (ibmSnap.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (ibmSnap.hasError) {
                return _buildIbmError(ibmSnap.error);
              }

              final ibm = ibmSnap.data ?? {};

              final ibmBalance = (ibm['balance'] as num?)?.toDouble() ?? 0.0;

              final ibmRequired = (ibm['required'] as num?)?.toDouble() ?? 0.0;

              final ibmStatus = ibm['status']?.toString() ?? 'Pending';

              final progress = ibmRequired > 0
                  ? (ibmBalance / ibmRequired).clamp(0.0, 1.0)
                  : 0.0;

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length + 1,
                    separatorBuilder: (_, _) =>
                        const Divider(color: Colors.white12),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Total Portfolio Value',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              currencyFormatter.format(totalValue),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),

                            // -------------------------------
                            // REAL KRAKEN 24H CHANGE
                            // -------------------------------
                            Text(
                              '${_changePercent >= 0 ? '+' : ''}'
                              '${_changePercent.toStringAsFixed(2)}%'
                              ' Past 24h',
                              style: TextStyle(
                                color: _changePercent >= 0
                                    ? Colors.greenAccent
                                    : Colors.redAccent,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(height: 16),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Available: '
                                  '${currencyFormatter.format(totalValue)}',
                                  style: const TextStyle(color: Colors.white70),
                                ),
                                Text(
                                  'On Order: '
                                  '${currencyFormatter.format(0.00)}',
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            // -------------------------------
                            // IBM WALLET CARD
                            // -------------------------------
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1D1E33),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'IBM Wallet Balance',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    currencyFormatter.format(ibmBalance),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Status: '
                                    '$ibmStatus',
                                    style: TextStyle(
                                      color: _statusColor(ibmStatus),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                      value: progress,
                                      minHeight: 10,
                                      backgroundColor: Colors.white12,
                                      valueColor: AlwaysStoppedAnimation(
                                        _statusColor(ibmStatus),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),
                          ],
                        );
                      }

                      final item = items[index - 1];

                      return InkWell(
                        onTap: () => _navigateToCoinDetail(item.symbol),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              if (item.logoUrl.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: Image.network(
                                    item.logoUrl,
                                    width: 32,
                                    height: 32,
                                    errorBuilder: (_, _, _) =>
                                        const Icon(Icons.error, size: 32),
                                  ),
                                )
                              else
                                const Padding(
                                  padding: EdgeInsets.only(right: 12),
                                  child: Icon(
                                    Icons.currency_bitcoin,
                                    size: 32,
                                    color: Colors.white54,
                                  ),
                                ),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                    Text(
                                      '${item.percent.toStringAsFixed(2)}%',
                                      style: const TextStyle(
                                        color: Colors.white38,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '${item.amount.toStringAsFixed(2)} '
                                    '${item.symbol}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                    ),
                                  ),
                                  Text(
                                    currencyFormatter.format(item.value),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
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
