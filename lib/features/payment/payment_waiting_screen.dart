import 'dart:async';
import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/core/qpos_service.dart';
import 'package:m_pay/features/payment/payment_processing_screen.dart';
import 'package:m_pay/features/payment/payment_failed_screen.dart';
import 'package:m_pay/features/payment/widgets/pincode_view.dart';

class PaymentWaitingScreen extends StatefulWidget {
  final String amount;
  final int amountValue;
  final String? callbackScheme;

  const PaymentWaitingScreen({
    super.key,
    required this.amount,
    required this.amountValue,
    this.callbackScheme,
  });

  @override
  State<PaymentWaitingScreen> createState() => _PaymentWaitingScreenState();
}

class _PaymentWaitingScreenState extends State<PaymentWaitingScreen> {
  StreamSubscription? _eventSubscription;
  Timer? _timeoutTimer;
  bool _isTransactionCancelled = false;
  Map<String, dynamic>? _cardData;

  @override
  void initState() {
    super.initState();
    _startTransaction();
    _setupEventListener();
    _startTimeoutTimer();
  }

  @override
  void dispose() {
    _eventSubscription?.cancel();
    _timeoutTimer?.cancel();
    super.dispose();
  }

  Future<void> _startTransaction() async {
    try {
      await QPosService().setCardTradeMode('TAP_INSERT_CARD');
      await QPosService().setAmount(widget.amountValue.toString());
      await QPosService().doTrade(60);
      print('Transaction started for amount: ${widget.amountValue}');
    } catch (e) {
      print('Error starting transaction: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Гүйлгээ эхлүүлэхэд алдаа гарлаа: $e')),
        );
        Navigator.of(context).pop();
      }
    }
  }

  void _setupEventListener() {
    _eventSubscription = QPosService().events.listen((event) {
      final eventType = event['type'];
      print('Payment event received: $eventType - $event');

      if (_isTransactionCancelled) {
        // Ignore events if transaction was cancelled
        return;
      }

      if (eventType == 'doTradeResult') {
        final rawData = event['data'];
        final cardData = _convertToStringDynamicMap(rawData);
        print('Card detected! Result: $cardData');

        // Store card data for transaction processing
        _cardData = cardData;

        // Cancel timeout timer since card was detected
        _timeoutTimer?.cancel();

        // Check if amount requires PIN
        if (widget.amountValue > 50000) {
          _showPinDialog();
        } else {
          _navigateToProcessing();
        }
      } else if (eventType == 'transactionResult') {
        final status = event['data']?['status'];
        print('Transaction result: $status');

        if (status == 'CANCEL') {
          _navigateToFailed('Гүйлгээ цуцлагдлаа');
        } else {
          _navigateToProcessing();
        }
      } else if (eventType == 'error') {
        final error = event['data']?['error'];
        print('Transaction error: $error');

        if (error == 'TIMEOUT') {
          _navigateToFailed('Хугацаа дууслаа');
        } else {
          _navigateToFailed('Гүйлгээ амжилтгүй');
        }
      }
    });
  }

  void _startTimeoutTimer() {
    _timeoutTimer = Timer(const Duration(seconds: 60), () {
      print('Transaction timeout - no card detected');
      if (mounted && !_isTransactionCancelled) {
        _navigateToFailed('Хугацаа дууслаа');
      }
    });
  }

  void _showPinDialog() {
    if (!mounted) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PincodeView(
        amount: widget.amount,
        onComplete: _navigateToProcessing,
        onError: () => _navigateToFailed('Пин код буруу'),
      ),
    );
  }

  void _navigateToProcessing() {
    if (!mounted || _cardData == null) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => PaymentProcessingScreen(
          amount: widget.amount,
          amountValue: widget.amountValue,
          cardData: _cardData!,
          callbackScheme: widget.callbackScheme,
        ),
      ),
    );
  }

  void _navigateToFailed(String errorMessage) {
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => PaymentFailedScreen(
          amount: widget.amount,
          errorMessage: errorMessage,
        ),
      ),
    );
  }

  Map<String, dynamic> _convertToStringDynamicMap(dynamic data) {
    if (data is Map<Object?, Object?>) {
      return data.map((key, value) {
        final stringKey = key?.toString() ?? '';
        final dynamicValue = value is Map<Object?, Object?>
            ? _convertToStringDynamicMap(value)
            : value;
        return MapEntry(stringKey, dynamicValue);
      });
    }
    return {};
  }

  Future<void> _cancelTransaction() async {
    _isTransactionCancelled = true;

    try {
      // Cancel the timeout timer
      _timeoutTimer?.cancel();

      // Try to stop the trade using the SDK method
      await QPosService().stopTrade();
      print('Transaction stopped via SDK');

      // Cancel event subscription
      _eventSubscription?.cancel();

      if (mounted) {
        _navigateToFailed('Гүйлгээ цуцлагдлаа');
      }
    } catch (e) {
      print('Error stopping transaction: $e');
      // Even if stopping fails, still navigate to failed screen
      _eventSubscription?.cancel();
      if (mounted) {
        _navigateToFailed('Гүйлгээ цуцлагдлаа');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 6.0,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _cancelTransaction,
                    icon: Icon(
                      Icons.arrow_back,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  Text(
                    'Төлбөр төлөх',
                    style: GoogleFonts.notoSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  const SizedBox(width: 48) // balance for symmetry with back button
                ],
              ),
            ),

            const Divider(height: 2, color: Colors.white),

            const SizedBox(height: 40),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AvatarGlow(
                    endRadius: 120.0,
                    duration: const Duration(milliseconds: 2000),
                    glowColor: theme.colorScheme.secondary,
                    child: Icon(
                      Icons.credit_card,
                      size: 96,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Картаа уншуулна уу',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.amount,
                    style: GoogleFonts.outfit(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
