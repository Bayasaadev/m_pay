# m_pay

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


4.4.1 Connection APIs
These APIs are used to initialize, connect, and disconnect QPOS devices (supports UART, Bluetooth, BLE, and USB communication modes).
1. getInstance
- Signature 
QPOSService getInstance(Context ctx, CommunicationMode mode)
- Inputs
Ctx: context
Mode: CommunicationMode.UART/BLUETOOTH/BLUETOOTH_BLE/USB_OTG_CDC_ACM
- Outputs
Return the QPOSService instance
- Usage Example 
QPOSService pos = QPOSService.getInstance(context, CommunicationMode.UART)

2. initListener
- Signature 
void initListener(Handler handler, QPOSServiceListener listener)
- Inputs
handler: The handler to perform UI operation
listener: An instance of QPOSServiceListener
- Outputs 
None

3. scanQPos2Mode
- Signature 
boolean scanQPos2Mode(Context context, long time)
- Inputs
context: context instance
time: the timeout for scan device
- Outputs 
None

4. stopScanQPos2Mode
- Signature 
Void stopScanQPos2Mode()
- Inputs 
None
- Outputs 
None

5. connectBluetoothDevice
- Signature
boolean connectBluetoothDevice(boolean auto, int bondtime, String blueToothAddress)
- Inputs
auto: if is true,can pair the device automatically, else is false, need pair the device manually
bondtime: the bluetooth bond time
blueToothAddress: device bluetooth mac address
- Outputs 
None
- Callback 
onRequestQposConnected

6. disconnectBT
- Signature 
void disconnectBT()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposDisconnected

7. startScanQposBLE
- Signature 
void startScanQposBLE(nt timeout)
- Inputs 
timeout: the timeout for scan device
- Outputs 
None

8. stopScanQposBLE
- Signature 
void stopScanQposBLE()
- Inputs 
None
- Outputs 
None

9. connectBLE
- Signature 
boolean connectBLE(String blueToothAddress)
- Inputs 
blueToothAddress: device bluetooth mac address
- Outputs
None
- Callback 
onRequestQposConnected

10. disconnectBLE
- Signature 
void disconnectBLE()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposDisconnected

11. openUsb
- Signature 
void openUsb()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposConnected

12. closeUsb
- Signature 
void closeUsb()
- Inputs 
None
- Outputs 
None
- Callback 
onRequestQposDisconnected