import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/components/list_container.dart';

class DeviceView extends StatefulWidget {
  const DeviceView({super.key});

  @override
  State<DeviceView> createState() => _DeviceViewState();
}

class _DeviceViewState extends State<DeviceView> {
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
              title: "Төхөөрөмжийн мэдээлэл",
              items: [
                ListItem(label: 'Serial ID:', value: "18319091298190"),
                ListItem(label: 'Device type:', value: "CR100D"),
                ListItem(label: 'Firmware version:', value: "1.2.0"),
                ListItem(label: 'Bettery level:', value: "99%"),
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
