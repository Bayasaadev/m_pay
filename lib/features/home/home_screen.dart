import 'package:flutter/material.dart';
import 'package:m_pay/features/home/widgets/about_view.dart';
import 'package:m_pay/features/home/widgets/manual_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Танилцуулга'),
              Tab(text: 'Заавар'),
            ],
          ),
        ),
        body: const TabBarView(children: [AboutView(), ManualView()]),
      ),
    );
  }
}
