import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:m_pay/core/qpos_service.dart';

class DeviceScanScreen extends StatefulWidget {
  final Function(bool) onDeviceConnected;

  const DeviceScanScreen({super.key, required this.onDeviceConnected});

  @override
  State<DeviceScanScreen> createState() => _DeviceScanScreenState();
}

class _DeviceScanScreenState extends State<DeviceScanScreen> {
  List<Map<String, String>> foundDevices = [];
  bool isScanning = true;
  StreamSubscription? _eventSubscription;

  @override
  void initState() {
    super.initState();
    _startScanning();
  }

  Future<void> _startScanning() async {
    await QPosService().init();
    await QPosService().scan(timeout: 30);

    _eventSubscription = QPosService().events.listen((event) {
      if (event['type'] == 'deviceFound') {
        final device = event['data'];
        setState(() {
          // Add if not exists
          if (!foundDevices.any((d) => d['address'] == device['address'])) {
            foundDevices.add({
              'name': device['name'] ?? 'Unknown Device',
              'address': device['address'],
            });
          }
        });
      }
    });

    // Stop scanning after 30 seconds
    Future.delayed(const Duration(seconds: 30), () {
      if (mounted) {
        setState(() => isScanning = false);
      }
    });
  }

  Future<void> _connectToDevice(String address) async {
    try {
      await QPosService().connect(address);
      widget.onDeviceConnected(true);
      if (mounted) {
        Navigator.pop(context); // Go back to settings
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Connection failed: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    _eventSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 6.0,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.arrow_back,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  Text(
                    'Төхөөрөмж хайх',
                    style: GoogleFonts.notoSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  const SizedBox(
                    width: 48,
                  ), // balance for symmetry with back button
                ],
              ),
            ),

            if (isScanning) ...[
              LinearProgressIndicator(
                color: theme.colorScheme.primary,
                backgroundColor: theme.colorScheme.surface,
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  'Төхөөрөмж хайж байна...',
                  style: GoogleFonts.notoSans(
                    color: theme.colorScheme.onSurface,
                    fontSize: 14,
                  ),
                ),
              ),
            ] else ...[
              Container(
                height: 4,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  'Хайлт дууссан',
                  style: GoogleFonts.notoSans(
                    color: theme.colorScheme.onSurface,
                    fontSize: 14,
                  ),
                ),
              ),
            ],

            const SizedBox(height: 20),

            Expanded(
              child: foundDevices.isEmpty
                ? Center(
                    child: Text(
                      isScanning ? 'Төхөөрөмж хайж байна...' : 'Төхөөрөмж олдсонгүй',
                      style: GoogleFonts.notoSans(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: foundDevices.length,
                    itemBuilder: (context, index) {
                      final device = foundDevices[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.cardColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListTile(
                          title: Text(
                            device['name']!,
                            style: GoogleFonts.notoSans(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            device['address']!,
                            style: GoogleFonts.notoSans(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.bluetooth,
                            color: Colors.blue,
                          ),
                          onTap: () => _connectToDevice(device['address']!),
                        ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}