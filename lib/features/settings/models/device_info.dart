class DeviceInfo {
  final String serialNo;
  final String deviceType;
  final String firmwareVersion;
  final String batteryPercentage;

  const DeviceInfo({
    required this.serialNo,
    required this.deviceType,
    required this.firmwareVersion,
    required this.batteryPercentage,
  });

  static const empty = DeviceInfo(
    serialNo: "Хоосон",
    deviceType: "Хоосон",
    firmwareVersion: "Хоосон",
    batteryPercentage: "Хоосон",
  );
}
