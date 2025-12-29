/// Model class for transaction request
class TransactionRequest {
  final String serialNo;
  final String merchantId;
  final int currency;
  final String traceNo;
  final String entryMode;
  final int amount;
  final String terminalId;
  final String zoneKey;
  final String pinKey;
  final String macKey;
  final String maskedPan;
  final String expiryDate;
  final String track2;
  final String tlvData;
  final String pinBlock;
  final String pinKsn;
  final String remark;

  const TransactionRequest({
    required this.serialNo,
    required this.merchantId,
    required this.currency,
    required this.traceNo,
    required this.entryMode,
    required this.amount,
    required this.terminalId,
    required this.zoneKey,
    required this.pinKey,
    required this.macKey,
    required this.maskedPan,
    required this.expiryDate,
    required this.track2,
    required this.tlvData,
    required this.pinBlock,
    required this.pinKsn,
    required this.remark,
  });

  /// Convert to JSON for API request
  Map<String, dynamic> toJson() {
    return {
      'serial_no': serialNo,
      'merchant_id': merchantId,
      'currency': currency,
      'trace_no': traceNo,
      'entry_mode': entryMode,
      'amount': amount,
      'terminal_id': terminalId,
      'zone_key': zoneKey,
      'pin_key': pinKey,
      'mac_key': macKey,
      'masked_pan': maskedPan,
      'expiry_date': expiryDate,
      'track2': track2,
      'tlv_data': tlvData,
      'pin_block': pinBlock,
      'pin_ksn': pinKsn,
      'remark': remark,
    };
  }

  @override
  String toString() {
    return 'TransactionRequest(serialNo: $serialNo, amount: $amount, merchantId: $merchantId)';
  }
}
