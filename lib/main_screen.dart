import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:m_pay/features/home/home_screen.dart';
import 'package:m_pay/features/payment/payment_screen.dart';
import 'package:m_pay/features/history/history_screen.dart';
import 'package:m_pay/features/settings/settings_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 1;

  static const List<Widget> _pages = [
    HomeScreen(),
    PaymentScreen(),
    HistoryScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/ic_m.svg',
              width: 24,
              height: 24,
              color: _selectedIndex == 0 ? Colors.white : Colors.grey,
            ),
            label: 'М пос',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Төлбөр',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Түүх',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Тохиргоо',
          ),
        ],
      ),
    );
  }
}
