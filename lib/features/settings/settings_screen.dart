import 'package:flutter/material.dart';
import 'package:m_pay/features/settings/widgets/connection_view.dart';
import 'package:m_pay/features/settings/widgets/device_view.dart';
import 'package:m_pay/features/settings/widgets/merchant_view.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Холболт'),
              Tab(text: 'Төхөөрөмж'),
              Tab(text: 'Мерчант'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [ConnectionView(), DeviceView(), MerchantView()],
        ),
      ),
    );
  }
}
