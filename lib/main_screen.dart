import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:m_pay/features/home/home_screen.dart';
import 'package:m_pay/features/payment/payment_screen.dart';
import 'package:m_pay/features/history/history_screen.dart';
import 'package:m_pay/features/settings/settings_screen.dart';
import 'package:m_pay/features/payment/external_payment_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 1;
  late StreamSubscription _intentDataStreamSubscription;

  static const List<Widget> _pages = [
    HomeScreen(),
    PaymentScreen(),
    HistoryScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  void initState() {
    super.initState();
    _setupDeepLinking();
  }

  @override
  void dispose() {
    _intentDataStreamSubscription.cancel();
    super.dispose();
  }

  void _setupDeepLinking() {
    // Handle initial deep link (when app is cold-started)
    ReceiveSharingIntent.getInitialText().then((String? initialText) {
      if (initialText != null && initialText.isNotEmpty) {
        print('Initial deep link received: $initialText');
        _processDeepLink(initialText);
      }
    });

    // Handle new deep links (when app is hot-started)
    _intentDataStreamSubscription = ReceiveSharingIntent.getTextStream().listen(
      (String? deepLinkData) {
        if (deepLinkData != null && deepLinkData.isNotEmpty) {
          print('Hot deep link received: $deepLinkData');
          _processDeepLink(deepLinkData);
        }
      },
      onError: (err) {
        print('Deep link error: $err');
      }
    );
  }

  void _processDeepLink(String deepLinkData) {
    try {
      // Parse the deep link data (expected format: mpay://payment?amount=15000&channel=Sunny Cafe&description=ORDER123&callback_scheme=sunnycafe)
      final uri = Uri.parse(deepLinkData);

      if (uri.scheme == 'mpay' && uri.host == 'payment') {
        final amount = uri.queryParameters['amount'];
        final channel = uri.queryParameters['channel'];
        final description = uri.queryParameters['description'];
        final callbackScheme = uri.queryParameters['callback_scheme'];

        if (amount != null && channel != null && callbackScheme != null) {
          // Navigate to external payment screen
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ExternalPaymentScreen(
                    amount: amount,
                    channel: channel,
                    description: description ?? '',
                    callbackScheme: callbackScheme,
                  ),
                ),
              );
            }
          });
        } else {
          print('Missing required parameters in deep link: amount=$amount, channel=$channel, callback_scheme=$callbackScheme');
        }
      } else {
        print('Invalid deep link format: $deepLinkData');
      }
    } catch (e) {
      print('Error processing deep link: $e');
    }
  }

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
