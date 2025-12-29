/// Model class for merchant/terminal information response
class MerchantInfo {
  final String serialNo;
  final String terminalId;
  final String merchantId;
  final String merchantName;
  final String type;
  final String zoneKey;
  final String pinKey;
  final String macKey;
  final DateTime createdAt;

  const MerchantInfo({
    required this.serialNo,
    required this.terminalId,
    required this.merchantId,
    required this.merchantName,
    required this.type,
    required this.zoneKey,
    required this.pinKey,
    required this.macKey,
    required this.createdAt,
  });

  /// Factory method to create MerchantInfo from JSON
  factory MerchantInfo.fromJson(Map<String, dynamic> json) {
    return MerchantInfo(
      serialNo: json['serial_no'] as String,
      terminalId: json['terminal_id'] as String,
      merchantId: json['merchant_id'] as String,
      merchantName: json['merchant_name'] as String,
      type: json['type'] as String,
      zoneKey: json['zone_key'] as String,
      pinKey: json['pin_key'] as String,
      macKey: json['mac_key'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  /// Convert MerchantInfo to JSON
  Map<String, dynamic> toJson() {
    return {
      'serial_no': serialNo,
      'terminal_id': terminalId,
      'merchant_id': merchantId,
      'merchant_name': merchantName,
      'type': type,
      'zone_key': zoneKey,
      'pin_key': pinKey,
      'mac_key': macKey,
      'created_at': createdAt.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'MerchantInfo(serialNo: $serialNo, terminalId: $terminalId, merchantId: $merchantId, merchantName: $merchantName)';
  }

  static MerchantInfo get empty => MerchantInfo(
    serialNo: "Хоосон",
    terminalId: "Хоосон",
    merchantId: "Хоосон",
    merchantName: "Хоосон",
    type: "Хоосон",
    zoneKey: "Хоосон",
    pinKey: "Хоосон",
    macKey: "Хоосон",
    createdAt: DateTime.now(),
  );
}
