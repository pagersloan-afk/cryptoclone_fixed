import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ecommerce_app/services/binance_portfolio_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:intl/intl.dart';

class TradeScreen extends StatefulWidget {
  const TradeScreen({super.key});

  @override
  State<TradeScreen> createState() => _TradeScreenState();
}

class _TradeScreenState extends State<TradeScreen> {
  final TextEditingController _amountController = TextEditingController();
  String _fromCurrency = 'BTC';
  String _toCurrency = 'ETH';
  double _rate = 0.0;
  bool _loading = false;
  DateTime? _lastUpdated;

  final BinancePortfolioService _priceService = BinancePortfolioService();

  final List<String> _currencies = ['BTC', 'ETH', 'SOL', 'MATIC', 'USDT'];

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() => setState(() {}));
    _fetchRate();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _fetchRate() async {
    if (!mounted) return;

    setState(() => _loading = true);

    try {
      final prices = await _priceService.fetchCurrentPrices([
        _fromCurrency,
        _toCurrency,
      ]);

      final fromUsd = prices[_fromCurrency.toUpperCase()];
      final toUsd = prices[_toCurrency.toUpperCase()];

      if (fromUsd != null && toUsd != null && fromUsd > 0 && toUsd > 0) {
        debugPrint('From: $_fromCurrency, USD price: $fromUsd');
        debugPrint('To: $_toCurrency, USD price: $toUsd');
        debugPrint('Calculated rate: ${toUsd / fromUsd}');
        final newRate = fromUsd / toUsd;

        if (!mounted) return;

        setState(() {
          _rate = newRate;
          _lastUpdated = DateTime.now();
          _loading = false;
        });

        return;
      }

      throw Exception(
        'Unable to get prices for $_fromCurrency and $_toCurrency',
      );
    } catch (e) {
      debugPrint('❌ Trade exchange rate error: $e');

      if (!mounted) return;

      setState(() {
        _rate = 0.0;
        _loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to fetch exchange rate')),
      );
    }
  }

  void _showSuccessAnimation() async {
    HapticFeedback.mediumImpact(); // ✅ Haptic feedback

    final player = AudioPlayer();
    await player.play(AssetSource('sounds/success.mp3')); // ✅ Play sound

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.asset(
              'assets/animations/success.json',
              repeat: false,
              width: 180,
              height: 180,
            ),
            const SizedBox(height: 12),
            const Text(
              'Send completed successfully!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Send confirmed'),
                    backgroundColor: Colors.green,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmation() {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    final received = amount * _rate;
    final userId = FirebaseAuth.instance.currentUser?.uid ?? 'anonymous';

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1D1E33),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Confirm Exchange',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text(
              'Exchange $amount $_fromCurrency for ${received.toStringAsFixed(4)} $_toCurrency?',
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    Navigator.pop(context);
                    await saveExchange(
                      userId: userId,
                      from: _fromCurrency,
                      to: _toCurrency,
                      amount: amount,
                      received: received,
                      rate: _rate,
                    );
                    _showSuccessAnimation();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exchange completed')),
                    );
                  },
                  child: const Text('Confirm'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final amount = double.tryParse(_amountController.text) ?? 0.0;
    final usdValue = amount * _rate;
    final formattedUsd = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: 2,
    ).format(usdValue);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0E1C),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Trade'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 700;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isDesktop ? 600 : double.infinity,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCurrencyCard('From', _fromCurrency, (String? val) {
                        if (val != null) {
                          setState(() => _fromCurrency = val);
                          _fetchRate();
                        }
                      }),
                      const SizedBox(height: 12),
                      _buildCurrencyCard('To', _toCurrency, (String? val) {
                        if (val != null) {
                          setState(() => _toCurrency = val);
                          _fetchRate();
                        }
                      }),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'Enter amount',
                          hintStyle: const TextStyle(color: Colors.white54),
                          filled: true,
                          fillColor: Colors.white10,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (_loading)
                        Shimmer.fromColors(
                          baseColor: Colors.grey[800]!,
                          highlightColor: Colors.grey[500]!,
                          child: Container(
                            height: 20,
                            width: 200,
                            color: Colors.white,
                          ),
                        )
                      else ...[
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, animation) =>
                              FadeTransition(opacity: animation, child: child),
                          child: Text(
                            (_rate > 0)
                                ? '1 $_fromCurrency ≈ ${_rate.toStringAsFixed(4)} $_toCurrency'
                                : 'Exchange rate unavailable',
                            key: ValueKey(_rate),
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (_amountController.text.isNotEmpty && _rate > 0)
                          Text(
                            '≈ $formattedUsd USD',
                            style: const TextStyle(color: Colors.white54),
                          ),
                        if (_lastUpdated != null)
                          Text(
                            'Last updated: ${DateFormat.yMd().add_jm().format(_lastUpdated!)}',
                            style: const TextStyle(color: Colors.white38),
                          ),
                      ],
                      const SizedBox(height: 40),
                      Center(
                        child: ElevatedButton(
                          onPressed: _showConfirmation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Exchange'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCurrencyCard(
    String label,
    String selected,
    ValueChanged<String?> onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Colors.white70)),
          const Spacer(),
          DropdownButton<String>(
            value: selected,
            dropdownColor: const Color(0xFF1D1E33),
            style: const TextStyle(color: Colors.white),
            underline: const SizedBox(),
            iconEnabledColor: Colors.white,
            items: _currencies.map((currency) {
              return DropdownMenuItem(
                value: currency,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/icons/${currency.toLowerCase()}.png',
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(currency, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Future<void> saveExchange({
    required String userId,
    required String from,
    required String to,
    required double amount,
    required double received,
    required double rate,
  }) async {
    await FirebaseFirestore.instance.collection('exchange_history').add({
      'userId': userId,
      'from': from,
      'to': to,
      'amount': amount,
      'received': received,
      'rate': rate,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
