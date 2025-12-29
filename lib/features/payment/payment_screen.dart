import 'package:flutter/material.dart';
import 'package:m_pay/features/payment/widgets/external_payment_view.dart';
import 'package:m_pay/features/payment/widgets/internal_payment_view.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Дотоод'),
              Tab(text: 'Гадаад'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            const InternalPaymentView(),
            const ExternalPaymentView(),
          ],
        ),
      ),
    );
  }
}
