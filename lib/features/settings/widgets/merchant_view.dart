import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/components/list_container.dart';

class MerchantView extends StatefulWidget {
  const MerchantView({super.key});

  @override
  State<MerchantView> createState() => _MerchantViewState();
}

class _MerchantViewState extends State<MerchantView> {
  void _onUpdate() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Шинэчлэгдлээ')));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ListContainer(
              title: "Мерчантын мэдээлэл",
              items: [
                ListItem(label: 'Serial ID:', value: "18319091298190"),
                ListItem(label: 'Terminal ID:', value: "CR000123"),
                ListItem(label: 'Merchant ID:', value: "MBM00012"),
                ListItem(label: 'Merchant name:', value: "Sunny Cafe"),
              ],
            ),

            const Spacer(),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onUpdate,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text(
                  'Мэдээлэл татах',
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
