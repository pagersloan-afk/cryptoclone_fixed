import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/models/portfolio_item.dart';
import 'package:ecommerce_app/services/binance_portfolio_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class SendSheet extends StatefulWidget {
  final PortfolioItem asset;
  final List<PortfolioItem> assets;
  final String userId;

  const SendSheet({
    required this.asset,
    required this.assets,
    required this.userId,
    super.key,
  });

  @override
  State<SendSheet> createState() => _SendSheetState();
}

class _SendSheetState extends State<SendSheet> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _recipientController = TextEditingController();
  final BinancePortfolioService _priceService = BinancePortfolioService();

  late PortfolioItem selectedAsset;
  double? _livePriceUsd;
  double _reservedCoinAmount = 0;
  bool _isLoadingPrice = true;
  bool _isLoadingReservations = true;
  bool _isSubmitting = false;

  final String accountName = 'igegvault.com Account';
  String get _symbol => selectedAsset.symbol.trim().toUpperCase();
  double get _totalCoinBalance => selectedAsset.amount;
  double get _coinBalance => math.max(0.0, _totalCoinBalance - _reservedCoinAmount);
  double get _availableUsd => _coinBalance * (_livePriceUsd ?? 0.0);

  @override
  void initState() {
    super.initState();
    selectedAsset = widget.asset;
    _refreshSelectedAssetPrice();
    _refreshReservedAmount();
  }

  Future<void> _refreshSelectedAssetPrice() async {
    final requestedSymbol = _symbol;
    if (mounted) {
      setState(() {
        _isLoadingPrice = true;
        _livePriceUsd = null;
      });
    }
    try {
      final prices = await _priceService.fetchCurrentPrices([requestedSymbol]);
      final price = prices[requestedSymbol];
      if (!mounted || _symbol != requestedSymbol) return;
      setState(() {
        _livePriceUsd = price != null && price.isFinite && price > 0 ? price : null;
        _isLoadingPrice = false;
      });
    } catch (_) {
      if (!mounted || _symbol != requestedSymbol) return;
      setState(() {
        _livePriceUsd = null;
        _isLoadingPrice = false;
      });
    }
  }

  Future<void> _refreshReservedAmount() async {
    final requestedSymbol = _symbol;
    if (mounted) setState(() => _isLoadingReservations = true);
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('sendRequests')
          .where('userId', isEqualTo: widget.userId)
          .where('status', isEqualTo: 'pending')
          .get();
      double reserved = 0;
      for (final doc in snapshot.docs) {
        final data = doc.data();
        if ((data['symbol'] ?? '').toString().toUpperCase() == requestedSymbol) {
          reserved += (data['coinAmount'] as num?)?.toDouble() ?? 0;
        }
      }
      if (!mounted || _symbol != requestedSymbol) return;
      setState(() {
        _reservedCoinAmount = reserved;
        _isLoadingReservations = false;
      });
    } catch (error) {
      debugPrint('Could not load pending send reservations: $error');
      if (!mounted || _symbol != requestedSymbol) return;
      setState(() => _isLoadingReservations = false);
    }
  }

  Future<void> _handleSend() async {
    if (_isSubmitting) return;
    final usdAmount = double.tryParse(_amountController.text.trim());
    final recipient = _recipientController.text.trim();
    final price = _livePriceUsd;

    if (recipient.isEmpty || usdAmount == null || !usdAmount.isFinite || usdAmount <= 0) {
      HapticFeedback.mediumImpact();
      _showError('Enter a valid USD amount and recipient address.');
      return;
    }
    if (_isLoadingPrice || _isLoadingReservations) {
      _showError('Your available balance is still loading. Please try again.');
      return;
    }
    if (price == null || price <= 0) {
      _showError('The current USD price for $_symbol is unavailable. Please try again later.');
      return;
    }

    final availableUsd = _coinBalance * price;
    if (!_totalCoinBalance.isFinite || _coinBalance <= 0 || usdAmount > availableUsd) {
      _showError('Insufficient $_symbol balance. Available to send: \$${availableUsd.toStringAsFixed(2)}.');
      return;
    }
    final coinAmount = usdAmount / price;
    if (!coinAmount.isFinite || coinAmount <= 0 || coinAmount > _coinBalance) {
      _showError('The amount entered exceeds your available balance.');
      return;
    }

    if (!mounted) return;
    setState(() => _isSubmitting = true);
    try {
      await FirebaseFirestore.instance.collection('sendRequests').add({
        'userId': widget.userId,
        'recipient': recipient,
        'symbol': _symbol,
        'amount': usdAmount,
        'usdAmount': usdAmount,
        'coinAmount': coinAmount,
        'priceUsdAtRequest': price,
        'status': 'pending',
        'timestamp': FieldValue.serverTimestamp(),
      });
      _amountController.clear();
      _recipientController.clear();
      await _refreshReservedAmount();
      if (!mounted) return;
      await _showProcessingDialog(usdAmount, recipient, coinAmount);
    } on FirebaseException catch (error, stackTrace) {
      debugPrint('Send request Firestore error: ${error.code}: ${error.message}');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        final detail = error.message?.trim();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Could not submit request (${error.code})${detail == null || detail.isEmpty ? '' : ': $detail'}'),
          duration: const Duration(seconds: 8),
        ));
      }
    } catch (error, stackTrace) {
      debugPrint('Send request unexpected error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not submit request: $error')));
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _showProcessingDialog(double usdAmount, String recipient, double coinAmount) async {
    HapticFeedback.mediumImpact();
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: const Color(0xFF1D1E33), borderRadius: BorderRadius.circular(16)),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.hourglass_top_rounded, size: 72, color: Colors.orangeAccent),
            const SizedBox(height: 16),
            const Text('Processing', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 8),
            Text(
              'Your send request for \$${usdAmount.toStringAsFixed(2)} '
              '(${coinAmount.toStringAsFixed(8)} $_symbol) to $recipient '
              'has been submitted and is awaiting network approval. You can check its status in your transaction history.',
              style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.45),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                if (mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12)),
              child: const Text('OK'),
            ),
          ]),
        ),
      ),
    );
  }

  void _showError(String message) {
    if (!mounted) return;
    showDialog<void>(context: context, builder: (dialogContext) => AlertDialog(
      title: const Text('Error'),
      content: Text(message),
      actions: [TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: const Text('OK'))],
    ));
  }

  @override
  void dispose() {
    _amountController.dispose();
    _recipientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formattedCoin = NumberFormat('#,##0.0000').format(_coinBalance);
    final formattedUsd = NumberFormat('#,##0.00').format(_availableUsd);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(color: Color(0xFF1D1E33), borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      child: SafeArea(top: false, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Send Funds', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
        const SizedBox(height: 12),
        const Text('Enter recipient wallet address and the USD amount to request.', style: TextStyle(color: Colors.white70), textAlign: TextAlign.center),
        const SizedBox(height: 20),
        DropdownButton<PortfolioItem>(
          value: widget.assets.contains(selectedAsset) ? selectedAsset : null,
          hint: const Text('Select asset'),
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          dropdownColor: const Color(0xFF1D1E33),
          style: const TextStyle(color: Colors.white, fontSize: 16),
          onChanged: _isSubmitting ? null : (newAsset) {
            if (newAsset == null) return;
            setState(() { selectedAsset = newAsset; _livePriceUsd = null; _reservedCoinAmount = 0; });
            _refreshSelectedAssetPrice();
            _refreshReservedAmount();
          },
          items: widget.assets.map((item) => DropdownMenuItem<PortfolioItem>(value: item, child: Text('${item.symbol.toUpperCase()} — \$${item.value.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white)))).toList(),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const CircleAvatar(radius: 20, backgroundColor: Colors.white12, child: Icon(Icons.currency_bitcoin, color: Colors.orangeAccent)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('$accountName — $_symbol', style: const TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 4),
              Text(
                _isLoadingReservations ? 'Checking available balance…' : _isLoadingPrice ? 'Available: $formattedCoin $_symbol · Loading USD price…' : _livePriceUsd == null ? 'Available: $formattedCoin $_symbol · USD price unavailable' : 'Available to send: $formattedCoin $_symbol ≈ USD \$$formattedUsd',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              if (_reservedCoinAmount > 0) Text('${NumberFormat('#,##0.00000000').format(_reservedCoinAmount)} $_symbol reserved for pending transfers', style: const TextStyle(color: Colors.orangeAccent, fontSize: 12)),
              if (_livePriceUsd != null) Text('Price: \$${_livePriceUsd!.toStringAsFixed(2)} per $_symbol', style: const TextStyle(color: Colors.white54, fontSize: 12)),
              if (!_isLoadingPrice && _livePriceUsd == null) TextButton(onPressed: _refreshSelectedAssetPrice, child: const Text('Retry price lookup')),
            ])),
          ]),
        ),
        const SizedBox(height: 20),
        TextField(controller: _recipientController, enabled: !_isSubmitting, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Recipient wallet address', hintStyle: const TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), suffixIcon: const Icon(Icons.account_balance_wallet, color: Colors.white54))),
        const SizedBox(height: 16),
        TextField(controller: _amountController, enabled: !_isSubmitting, keyboardType: const TextInputType.numberWithOptions(decimal: true), inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,8}'))], style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Amount (USD)', hintStyle: const TextStyle(color: Colors.white54), filled: true, fillColor: Colors.white10, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
        const SizedBox(height: 20),
        SizedBox(width: double.infinity, child: ElevatedButton(
          onPressed: (_isSubmitting || _isLoadingPrice || _isLoadingReservations) ? null : _handleSend,
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: _isSubmitting ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Confirm Send'),
        )),
      ]))),
    );
  }
}
