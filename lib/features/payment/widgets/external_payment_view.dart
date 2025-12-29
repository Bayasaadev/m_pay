import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/components/list_container.dart';
import 'package:m_pay/core/qpos_service.dart';
import 'package:m_pay/features/payment/payment_waiting_screen.dart';

class ExternalPaymentView extends StatefulWidget {
  const ExternalPaymentView({super.key});

  @override
  State<ExternalPaymentView> createState() => _ExternalPaymentViewState();
}

class _ExternalPaymentViewState extends State<ExternalPaymentView> {
  final String _amount = '30000';
  final String _channel = "UB CAB";
  final String _description = "Такси төлбөр";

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

  Future<void> _onConfirm() async {
    try {
      // Check if device is connected
      final isConnected = await QPosService().checkConnection();
      if (!isConnected) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Төхөөрөмж холбогдоогүй байна.')),
          );
        }
        return;
      }

      final formatted = _formatAmount(_amount);
      if (mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => PaymentWaitingScreen(
              amount: '$formatted ₮',
              amountValue: int.parse(_amount),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Алдаа гарлаа: $e')),
        );
      }
    }
  }

  void _onCancel() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Цуцлагдлаа')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListContainer(
              title: "Төлбөр баталгаажуулалт",
              items: [
                ListItem(
                  label: 'Үнийн дүн:',
                  value: '${_formatAmount(_amount)} ₮',
                ),
                ListItem(label: 'Суваг:', value: _channel),
                ListItem(label: 'Тайлбар:', value: _description),
              ],
            ),

            const Spacer(),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onConfirm,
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
                onPressed: _onCancel,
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
}
