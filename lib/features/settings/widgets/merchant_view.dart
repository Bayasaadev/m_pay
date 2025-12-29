import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/components/list_container.dart';
import 'package:m_pay/features/settings/models/merchant_info.dart';

class MerchantView extends StatefulWidget {
  final MerchantInfo merchantInfo;
  final VoidCallback onUpdatePressed;

  const MerchantView({
    super.key,
    required this.merchantInfo,
    required this.onUpdatePressed,
  });

  @override
  State<MerchantView> createState() => _MerchantViewState();
}

class _MerchantViewState extends State<MerchantView> {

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
                ListItem(label: 'Serial ID:', value: widget.merchantInfo.serialNo),
                ListItem(label: 'Terminal ID:', value: widget.merchantInfo.terminalId),
                ListItem(label: 'Merchant ID:', value: widget.merchantInfo.merchantId),
                ListItem(label: 'Merchant name:', value: widget.merchantInfo.merchantName),
              ],
            ),

            const Spacer(),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: widget.onUpdatePressed,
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
