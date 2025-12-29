import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentFailedScreen extends StatelessWidget {
  final String amount;
  final String errorMessage;
  final String? callbackScheme;
  final int errorCode;

  const PaymentFailedScreen({
    super.key,
    required this.amount,
    this.errorMessage = 'Гүйлгээ амжилтгүй',
    this.callbackScheme,
    this.errorCode = 400,
  });

  void _handleBack() {
    if (callbackScheme != null) {
      // TODO: Implement callback to external app
      print('Return to $callbackScheme with error: $errorCode - $errorMessage');
    }
    // For now, just close the screen
    // Navigator.of(context).pop();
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
                  // Error icon
                  Icon(
                    Icons.error,
                    size: 120,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    errorMessage,
                    style: GoogleFonts.notoSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Return button
                  SizedBox(
                    width: 300,
                    child: ElevatedButton(
                      onPressed: () => _handleBack(),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Буцах'),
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
}
