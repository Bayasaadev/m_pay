import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/features/payment/payment_waiting_screen.dart';

class InternalPaymentView extends StatefulWidget {
  const InternalPaymentView({super.key});

  @override
  State<InternalPaymentView> createState() => _InternalPaymentViewState();
}

class _InternalPaymentViewState extends State<InternalPaymentView> {
  String _amount = '0';

  void _append(String digits) {
    setState(() {
      if (_amount == '0') {
        // If starting at 0, ignore adding more zeros
        if (digits == '0' || digits == '00') return;
        _amount = digits;
      } else {
        _amount = '$_amount$digits';
      }
      // limit to reasonable length
      if (_amount.length > 8) {
        _amount = _amount.substring(0, 8);
      }
    });
  }

  void _backspace() {
    setState(() {
      if (_amount.length <= 1) {
        _amount = '0';
      } else {
        _amount = _amount.substring(0, _amount.length - 1);
      }
    });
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

  void _onPay() {
    final formatted = _formatAmount(_amount);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PaymentWaitingScreen(amount: '$formatted ₮'),
      ),
    );
  }

  Widget _key(String label, {Widget? child, VoidCallback? onTap}) {
    final theme = Theme.of(context);

    Widget content;
    if (child != null) {
      content = IconTheme(
        data: IconThemeData(color: theme.colorScheme.primary, size: 32),
        child: child,
      );
    } else {
      content = Text(
        label,
        style: GoogleFonts.outfit(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.primary,
        ),
      );
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: theme.colorScheme.primary,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: content,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Text(
              'Дүн оруулна уу',
              style: GoogleFonts.notoSans(
                fontSize: 14,
                color: theme.colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${_formatAmount(_amount)} ₮',
              style: GoogleFonts.outfit(
                fontSize: 48,
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.primary,
              ),
            ),
            // keypad centered in middle
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        _key('1', onTap: () => _append('1')),
                        _key('2', onTap: () => _append('2')),
                        _key('3', onTap: () => _append('3')),
                      ],
                    ),
                    Row(
                      children: [
                        _key('4', onTap: () => _append('4')),
                        _key('5', onTap: () => _append('5')),
                        _key('6', onTap: () => _append('6')),
                      ],
                    ),
                    Row(
                      children: [
                        _key('7', onTap: () => _append('7')),
                        _key('8', onTap: () => _append('8')),
                        _key('9', onTap: () => _append('9')),
                      ],
                    ),
                    Row(
                      children: [
                        _key('0', onTap: () => _append('0')),
                        _key('00', onTap: () => _append('00')),
                        _key(
                          'bs',
                          child: const Icon(Icons.backspace),
                          onTap: _backspace,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onPay,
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
          ],
        ),
      ),
    );
  }
}
