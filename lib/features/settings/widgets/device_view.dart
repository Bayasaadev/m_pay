import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/components/list_container.dart';
import 'package:m_pay/features/settings/models/device_info.dart';

class DeviceView extends StatelessWidget {
  final DeviceInfo deviceInfo;
  final VoidCallback onUpdatePressed;

  const DeviceView({
    super.key,
    required this.deviceInfo,
    required this.onUpdatePressed,
  });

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
                ListItem(label: 'Serial ID:', value: deviceInfo.serialNo),
                ListItem(label: 'Device type:', value: deviceInfo.deviceType),
                ListItem(label: 'Firmware version:', value: deviceInfo.firmwareVersion),
                ListItem(label: 'Bettery level:', value: deviceInfo.batteryPercentage),
              ],
            ),

            const Spacer(),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onUpdatePressed,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text(
                  'Шинэчлэх',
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
