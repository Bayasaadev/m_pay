import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/features/payment/payment_processing_screen.dart';
import 'package:m_pay/features/payment/widgets/pincode_view.dart';

class PaymentWaitingScreen extends StatelessWidget {
  final String amount;
  const PaymentWaitingScreen({super.key, required this.amount});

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
                    onPressed: () => Navigator.of(context).pop(),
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
                  IconButton(
                    onPressed: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => PincodeView(
                        amount: amount,
                        onComplete: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                PaymentProcessingScreen(amount: amount),
                          ),
                        ),
                      ),
                    ),
                    icon: Icon(Icons.check, color: theme.colorScheme.onSurface),
                  ),
                  // const SizedBox(
                  //   width: 48,
                  // ), // balance for symmetry with back button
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
                    amount,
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
