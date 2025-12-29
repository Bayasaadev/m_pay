import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/core/qpos_service.dart';
import 'package:m_pay/core/backend_service.dart';
import 'package:m_pay/features/settings/models/merchant_info.dart';
import 'package:m_pay/features/payment/models/transaction_request.dart';
import 'package:m_pay/features/payment/payment_success_screen.dart';
import 'package:m_pay/features/payment/payment_failed_screen.dart';

class PaymentProcessingScreen extends StatefulWidget {
  final String amount;
  final int amountValue;
  final Map<String, dynamic> cardData;
  final String? callbackScheme;

  const PaymentProcessingScreen({
    super.key,
    required this.amount,
    required this.amountValue,
    required this.cardData,
    this.callbackScheme,
  });

  @override
  State<PaymentProcessingScreen> createState() => _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen> {
  String? _posId;
  MerchantInfo? _merchantInfo;
  StreamSubscription? _eventSubscription;

  @override
  void initState() {
    super.initState();
    _setupEventListener();
    _processTransaction();
  }

  @override
  void dispose() {
    _eventSubscription?.cancel();
    super.dispose();
  }

  void _setupEventListener() {
    _eventSubscription = QPosService().events.listen((event) {
      final eventType = event['type'] as String?;
      if (eventType == 'posIdResult') {
        final rawData = event['data'];
        final data = _convertToStringDynamicMap(rawData);
        final posIdData = data['data'] as Map<String, dynamic>?;
        _posId = posIdData?['posId'] as String?;
        print('Extracted posId: $_posId');
      }
    });
  }

  Future<void> _processTransaction() async {
    try {
      // Step 1: Get POS ID from SDK
      await QPosService().getPosId();
      await Future.delayed(const Duration(milliseconds: 500));

      // Wait for POS ID to be available
      int attempts = 0;
      while (_posId == null && attempts < 10) {
        await Future.delayed(const Duration(milliseconds: 100));
        attempts++;
      }

      if (_posId == null) {
        throw Exception('Failed to get POS ID from device');
      }

      // Step 2: Get terminal info from backend using posId
      _merchantInfo = await BackendService.getTerminalInfo(_posId!);

      // Step 3: Submit transaction with constructed body
      final transactionRequest = _buildTransactionRequest();
      await BackendService.submitTransaction(transactionRequest);

      // Success
      if (mounted) {
        _navigateToSuccess();
      }

    } catch (e) {
      print('Transaction processing error: $e');
      if (mounted) {
        String errorMessage = 'Гүйлгээ амжилтгүй';
        if (e is BackendException) {
          errorMessage = 'Гүйлгээ амжилтгүй: ${e.message}';
        }
        _navigateToFailed(errorMessage);
      }
    }
  }

  TransactionRequest _buildTransactionRequest() {
    if (_posId == null || _merchantInfo == null) {
      throw Exception('Missing required data for transaction');
    }

    // Extract card data
    final cardData = widget.cardData['data'] as Map<String, dynamic>? ?? {};

    // Generate trace number using posId + timestamp
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    final traceNo = '${_posId!.substring(_posId!.length - 6)}${timestamp.substring(timestamp.length - 6)}';

    return TransactionRequest(
      serialNo: _posId!,
      merchantId: _merchantInfo!.merchantId,
      currency: 496, // Mongolian Tugrik
      traceNo: traceNo,
      entryMode: 'NFC', // NFC by default
      amount: widget.amountValue,
      terminalId: _merchantInfo!.terminalId,
      zoneKey: _merchantInfo!.zoneKey,
      pinKey: _merchantInfo!.pinKey,
      macKey: _merchantInfo!.macKey,
      maskedPan: cardData['maskedPAN'] ?? '',
      expiryDate: cardData['expiryDate'] ?? '',
      track2: cardData['encTrack2'] ?? '',
      tlvData: '', // empty by default
      pinBlock: '', // empty by default
      pinKsn: '', // empty by default
      remark: 'Мерчантын гүйлгээ - ${_merchantInfo!.terminalId}',
    );
  }

  void _navigateToSuccess() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => PaymentSuccessScreen(
          amount: widget.amount,
          callbackScheme: widget.callbackScheme,
        ),
      ),
    );
  }

  void _navigateToFailed(String errorMessage) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => PaymentFailedScreen(
          amount: widget.amount,
          errorMessage: errorMessage,
          callbackScheme: widget.callbackScheme,
        ),
      ),
    );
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
            const SizedBox(height: 40),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 80.0,
                    width: 80.0,
                    child: CircularProgressIndicator(
                      color: theme.colorScheme.secondary,
                      strokeWidth: 6.0,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Боловсруулж байна...',
                    style: GoogleFonts.notoSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.secondary,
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

            const SizedBox(height: 40),
          ],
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
}
