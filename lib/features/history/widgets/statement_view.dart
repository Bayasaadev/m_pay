import 'package:flutter/material.dart';

class StatementView extends StatefulWidget {
  const StatementView({super.key});

  @override
  State<StatementView> createState() => _StatementViewState();
}

class _StatementViewState extends State<StatementView> {
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('ПОС-н хуулга'));
  }
}
