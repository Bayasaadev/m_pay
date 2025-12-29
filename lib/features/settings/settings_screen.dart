import 'dart:async';
import 'package:flutter/material.dart';
import 'package:m_pay/core/qpos_service.dart';
import 'package:m_pay/core/backend_service.dart';
import 'package:m_pay/features/settings/models/device_info.dart';
import 'package:m_pay/features/settings/models/merchant_info.dart';
import 'package:m_pay/features/settings/widgets/connection_view.dart';
import 'package:m_pay/features/settings/widgets/device_view.dart';
import 'package:m_pay/features/settings/widgets/merchant_view.dart';
import 'device_scan_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool connectionStatus = false; // Default false
  DeviceInfo deviceInfo = DeviceInfo.empty;
  MerchantInfo merchantInfo = MerchantInfo.empty;
  StreamSubscription? _deviceInfoSubscription;

  @override
  void initState() {
    super.initState();
    _initializeConnection();
    _setupDeviceInfoListener();
  }

  @override
  void dispose() {
    _deviceInfoSubscription?.cancel();
    super.dispose();
  }

  Future<void> _initializeConnection() async {
    try {
      await QPosService().init();
      final isConnected = await QPosService().checkConnection();
      setState(() => connectionStatus = isConnected);
    } catch (e) {
      // Handle error
    }
  }

  void _onConnectionStatusChanged(bool newStatus) {
    setState(() => connectionStatus = newStatus);
  }

  void _navigateToScan() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DeviceScanScreen(
          onDeviceConnected: _onConnectionStatusChanged,
        ),
      ),
    );
  }

  void _setupDeviceInfoListener() {
    _deviceInfoSubscription = QPosService().events.listen((event) {
      final eventType = event['type'];
      final eventData = event['data'];

      print('Device info event received: $eventType, data: $eventData');

      if (eventType == 'posIdResult' && eventData is Map) {
        final nestedData = eventData['data'];
        if (nestedData is Map) {
          final posId = nestedData['posId'] ?? deviceInfo.serialNo;
          print('Extracted posId: $posId');
          setState(() {
            deviceInfo = DeviceInfo(
              serialNo: posId,
              deviceType: deviceInfo.deviceType,
              firmwareVersion: deviceInfo.firmwareVersion,
              batteryPercentage: deviceInfo.batteryPercentage,
            );
          });
        }
      } else if (eventType == 'posInfoResult' && eventData is Map) {
        final nestedData = eventData['data'];
        if (nestedData is Map) {
          final hardwareVersion = nestedData['hardwareVersion'] ?? deviceInfo.deviceType;
          final firmwareVersion = nestedData['firmwareVersion'] ?? deviceInfo.firmwareVersion;
          final batteryPercentage = nestedData['batteryPercentage'] ?? deviceInfo.batteryPercentage;

          print('Extracted hardwareVersion: $hardwareVersion, firmwareVersion: $firmwareVersion, batteryPercentage: $batteryPercentage');

          setState(() {
            deviceInfo = DeviceInfo(
              serialNo: deviceInfo.serialNo,
              deviceType: hardwareVersion,
              firmwareVersion: firmwareVersion,
              batteryPercentage: batteryPercentage,
            );
          });
        }
      }
    });
  }

  Future<void> _updateDeviceInfo() async {
    try {
      // Call getPosId first and wait a bit before getPosInfo
      await QPosService().getPosId();
      await Future.delayed(const Duration(milliseconds: 500));

      // Check if we got the posId before proceeding
      if (deviceInfo.serialNo != "Хоосон") {
        await QPosService().getPosInfo();
      }
    } catch (e) {
      print('Error updating device info: $e');
    }
  }

  Future<void> _updateMerchantInfo() async {
    try {
      // First check if backend is reachable
      final isReachable = await BackendService.isBackendReachable();
      if (!isReachable) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Сервертэй холбогдож чадсангүй.')),
          );
        }
        print('Backend is not reachable');
        return;
      }

      print('Backend is reachable');

      // Get posId from device
      await QPosService().getPosId();
      await Future.delayed(const Duration(milliseconds: 500));

      // Get the current serial number from device info
      final serialNo = deviceInfo.serialNo;
      if (serialNo != "Хоосон" && serialNo.isNotEmpty) {
        // Call backend API to get merchant info
        final fetchedMerchantInfo = await BackendService.getTerminalInfo(serialNo);
        setState(() {
          merchantInfo = fetchedMerchantInfo;
        });
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('POS ID олдсонгүй. Төхөөрөмжийг холбоно уу.')),
          );
        }
      }
    } catch (e) {
      print('Error updating merchant info: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Мерчантын мэдээлэл татахад алдаа гарлаа: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Холболт'),
              Tab(text: 'Төхөөрөмж'),
              Tab(text: 'Мерчант'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ConnectionView(
              connectionStatus: connectionStatus,
              onScanPressed: _navigateToScan,
            ),
            DeviceView(
              deviceInfo: deviceInfo,
              onUpdatePressed: _updateDeviceInfo,
            ),
            MerchantView(
              merchantInfo: merchantInfo,
              onUpdatePressed: _updateMerchantInfo,
            ),
          ],
        ),
      ),
    );
  }
}
