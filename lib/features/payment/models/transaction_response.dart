/// Base class for transaction responses
abstract class TransactionResponse {
  const TransactionResponse();
}

/// Success response for transaction
class TransactionSuccessResponse extends TransactionResponse {
  final int tranNo;
  final String description;
  final String responseCode;
  final String approvalCode;
  final String issuerResponseTlv;

  const TransactionSuccessResponse({
    required this.tranNo,
    required this.description,
    required this.responseCode,
    required this.approvalCode,
    required this.issuerResponseTlv,
  });

  /// Factory method to create from JSON
  factory TransactionSuccessResponse.fromJson(Map<String, dynamic> json) {
    return TransactionSuccessResponse(
      tranNo: json['tran_no'] as int,
      description: json['description'] as String,
      responseCode: json['response_code'] as String,
      approvalCode: json['approval_code'] as String,
      issuerResponseTlv: json['issuer_response_tlv'] as String? ?? '',
    );
  }

  @override
  String toString() {
    return 'TransactionSuccessResponse(tranNo: $tranNo, responseCode: $responseCode, approvalCode: $approvalCode)';
  }
}

/// Failure response for transaction
class TransactionFailureResponse extends TransactionResponse {
  final String message;

  const TransactionFailureResponse({
    required this.message,
  });

  /// Factory method to create from JSON
  factory TransactionFailureResponse.fromJson(Map<String, dynamic> json) {
    return TransactionFailureResponse(
      message: json['message'] as String,
    );
  }

  @override
  String toString() {
    return 'TransactionFailureResponse(message: $message)';
  }
}
