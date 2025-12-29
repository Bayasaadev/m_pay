import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/components/list_container.dart';
import 'package:m_pay/core/qpos_service.dart';
import 'package:m_pay/features/payment/payment_waiting_screen.dart';

class ExternalPaymentScreen extends StatefulWidget {
  final String amount;
  final String channel;
  final String description;
  final String callbackScheme;

  const ExternalPaymentScreen({
    super.key,
    required this.amount,
    required this.channel,
    required this.description,
    required this.callbackScheme,
  });

  @override
  State<ExternalPaymentScreen> createState() => _ExternalPaymentScreenState();
}

class _ExternalPaymentScreenState extends State<ExternalPaymentScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
             ListContainer(
              title: "Төлбөр баталгаажуулалт",
              items: [
                ListItem(
                  label: 'Үнийн дүн:',
                  value: '${_formatAmount(widget.amount)} ₮',
                ),
                ListItem(label: 'Суваг:', value: widget.channel),
                ListItem(label: 'Тайлбар:', value: widget.description),
              ],
            ),

            const Spacer(),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _startPayment(),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text(
                  'Төлөх',
                  style: GoogleFonts.notoSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _cancelPayment(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  side: BorderSide(color: theme.colorScheme.error),
                  foregroundColor: theme.colorScheme.error,
                ),
                child: Text(
                  'Цуцлах',
                  style: GoogleFonts.notoSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatAmount(String digits) {
    if (digits.isEmpty) return '0';
    final rev = digits.split('').reversed.join();
    final chunks = <String>[];
    for (var i = 0; i < rev.length; i += 3) {
      chunks.add(rev.substring(i, i + 3 > rev.length ? rev.length : i + 3));
    }
    final joined = chunks.join(',');
    return joined.split('').reversed.join();
  }

  void _startPayment() async {
    // Check connection first
    final isConnected = await QPosService().checkConnection();
    if (!isConnected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Төхөөрөмж холбогдоогүй байна')),
      );
      return;
    }

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentWaitingScreen(
          amount: widget.amount,
          amountValue: int.parse(widget.amount.replaceAll('₮', '').replaceAll(',', '')),
          callbackScheme: widget.callbackScheme,
        ),
      ),
    );
  }

  void _cancelPayment() {
    // Return to calling app with cancel status
    _returnToCaller('cancelled', 'Цуцлагдлаа');
  }

  void _returnToCaller(String status, String message) {
    // This will be implemented when we add url_launcher
    print('Return to caller: $status - $message');
    // For now, just close the app or go back
    Navigator.of(context).pop();
  }
}