import 'dart:async';
import 'package:flutter/services.dart';

class QPosService {
  static final QPosService _instance = QPosService._internal();
  factory QPosService() => _instance;
  QPosService._internal();

  static const MethodChannel _methodChannel = MethodChannel('qpos/method');
  static const EventChannel _eventChannel = EventChannel('qpos/event');

  final StreamController<Map<String, dynamic>> _eventController =
      StreamController<Map<String, dynamic>>.broadcast();
  bool _isInitialized = false;
  StreamSubscription<dynamic>? _eventSubscription;

  Stream<Map<String, dynamic>> get events => _eventController.stream;

  /// Initializes the SDK and sets up the event listener.
  ///
  /// This method must be called before using any other SDK methods.
  /// It establishes the communication channels with the native SDK.
  /// This is idempotent - calling it multiple times won't reinitialize if already initialized.
  Future<void> init() async {
    if (_isInitialized) {
      // Already initialized, just ensure event listener is set up
      _eventSubscription ??= _eventChannel.receiveBroadcastStream().listen((
        event,
      ) {
        if (event is Map) {
          _eventController.add(Map<String, dynamic>.from(event));
        }
      });
      return;
    }

    try {
      await _methodChannel.invokeMethod('init');

      _eventSubscription = _eventChannel.receiveBroadcastStream().listen((
        event,
      ) {
        print('QPos received event: $event');
        if (event is Map) {
          final eventMap = Map<String, dynamic>.from(event);
          final eventType = eventMap['type'];
          if (eventType == 'posIdResult' || eventType == 'posInfoResult') {
            print('QPos device info event: $eventType - ${eventMap['data']}');
          }
          _eventController.add(eventMap);
        }
      });

      _isInitialized = true;
    } on PlatformException {
      // Error handling is done via event channel
    }
  }

  /// Starts scanning for nearby Bluetooth POS devices.
  ///
  /// [timeout] Maximum time in seconds to scan for devices (default: 30).
  Future<void> scan({int timeout = 30}) async {
    try {
      await _methodChannel.invokeMethod('scan', {'timeout': timeout});
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Stops the ongoing Bluetooth scan.
  Future<void> stopScan() async {
    try {
      await _methodChannel.invokeMethod('stopScan');
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Connects to a POS device via Bluetooth.
  ///
  /// [address] The Bluetooth MAC address of the device to connect to.
  Future<void> connect(String address) async {
    try {
      await _methodChannel.invokeMethod('connect', {'address': address});
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Disconnects from the currently connected POS device.
  Future<void> disconnect() async {
    try {
      await _methodChannel.invokeMethod('disconnect');
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Starts scanning for nearby BLE POS devices.
  ///
  /// [timeout] Maximum time in seconds to scan for devices (default: 30).
  Future<void> scanBLE({int timeout = 30}) async {
    try {
      await _methodChannel.invokeMethod('scanBLE', {'timeout': timeout});
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Sets the card trade mode (what types of cards are accepted).
  ///
  /// [mode] Card trade mode (default: 'TAP_INSERT_CARD')
  Future<void> setCardTradeMode([String mode = 'TAP_INSERT_CARD']) async {
    try {
      await _methodChannel.invokeMethod('setCardTradeMode', {'mode': mode});
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Sets the transaction amount and parameters.
  ///
  /// [amount] Transaction amount in cents
  /// [cashbackAmount] Cashback amount in cents
  /// [currencyCode] Currency code (496 for Mongolian Tugrik)
  /// [transactionType] Type of transaction (default: 'PAYMENT')
  Future<void> setAmount(
    String amount, [
    String cashbackAmount = '',
    String currencyCode = '496',
    String transactionType = 'PAYMENT',
  ]) async {
    try {
      await _methodChannel.invokeMethod('setAmount', {
        'amount': amount,
        'cashbackAmount': cashbackAmount,
        'currencyCode': currencyCode,
        'transactionType': transactionType,
      });
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Starts the transaction process.
  ///
  /// [timeout] Timeout in seconds (default: 60)
  Future<void> doTrade([int timeout = 60]) async {
    try {
      await _methodChannel.invokeMethod('doTrade', {'timeout': timeout});
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Stops the ongoing trade.
  Future<void> stopTrade() async {
    try {
      await _methodChannel.invokeMethod('stopTrade');
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Stops the ongoing BLE scan.
  Future<void> stopScanBLE() async {
    try {
      await _methodChannel.invokeMethod('stopScanBLE');
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Connects to a POS device via BLE.
  ///
  /// [address] The Bluetooth MAC address of the device to connect to.
  Future<void> connectBLE(String address) async {
    try {
      await _methodChannel.invokeMethod('connectBLE', {'address': address});
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Disconnects from the currently connected POS device.
  Future<void> disconnectBLE() async {
    try {
      await _methodChannel.invokeMethod('disconnectBLE');
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Retrieves the POS device ID (serial number).
  /// Result is delivered via the event channel as 'posIdResult'.
  Future<void> getPosId() async {
    try {
      await _methodChannel.invokeMethod('getPosId');
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Retrieves POS device information (battery, hardware version, etc.).
  /// Result is delivered via the event channel as 'posInfoResult'.
  Future<void> getPosInfo() async {
    try {
      await _methodChannel.invokeMethod('getPosInfo');
    } on PlatformException {
      // Error handling is done via event channel
      rethrow;
    }
  }

  /// Checks if the POS device is actually connected.
  ///
  /// This verifies the real connection status with the SDK, not just the app state.
  /// Useful when app is opened via deep link to verify if connection is still active.
  Future<bool> checkConnection() async {
    try {
      final result = await _methodChannel.invokeMethod<bool>('checkConnection');
      return result ?? false;
    } catch (e) {
      return false;
    }
  }

  /// Disposes the service and cancels subscriptions.
  ///
  /// Note: This should rarely be called as the service is a singleton.
  void dispose() {
    _eventSubscription?.cancel();
    _eventSubscription = null;
    _isInitialized = false;
  }
}
