import 'package:flutter/material.dart';
import 'package:m_pay/features/history/widgets/report_view.dart';
import 'package:m_pay/features/history/widgets/settlement_view.dart';
import 'package:m_pay/features/history/widgets/statement_view.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Хуулга'),
              Tab(text: 'Хаалт'),
              Tab(text: 'Тайлан'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [StatementView(), SettlementView(), ReportView()],
        ),
      ),
    );
  }
}
