import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:m_pay/features/settings/models/merchant_info.dart';
import 'package:m_pay/features/payment/models/transaction_request.dart';
import 'package:m_pay/features/payment/models/transaction_response.dart';

/// Backend service for API communication
class BackendService {
  static const String _baseUrl = 'https://m-pos-backend.onrender.com';

  /// Get terminal information by serial number
  ///
  /// Returns [MerchantInfo] if successful, throws [BackendException] on error
  static Future<MerchantInfo> getTerminalInfo(String serialNo) async {
    try {
      final url = Uri.parse('$_baseUrl/terminals/$serialNo');
      print('BackendService: Fetching terminal info from: $url');

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      print('BackendService: Response status: ${response.statusCode}');
      print('BackendService: Response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        final merchantInfo = MerchantInfo.fromJson(jsonData);
        print('BackendService: Successfully parsed merchant info: $merchantInfo');
        return merchantInfo;
      } else if (response.statusCode == 404) {
        throw BackendException('Terminal not found for serial: $serialNo', response.statusCode);
      } else {
        throw BackendException('Failed to get terminal info: ${response.statusCode}', response.statusCode);
      }
    } on http.ClientException catch (e) {
      print('BackendService: Network error: $e');
      throw BackendException('Network error: ${e.message}', 0);
    } on FormatException catch (e) {
      print('BackendService: JSON parsing error: $e');
      throw BackendException('Invalid response format: ${e.message}', 0);
    } catch (e) {
      print('BackendService: Unexpected error: $e');
      throw BackendException('Unexpected error: $e', 0);
    }
  }

  /// Submit a transaction to the backend
  ///
  /// Returns [TransactionSuccessResponse] if successful, throws [BackendException] on error
  static Future<TransactionSuccessResponse> submitTransaction(TransactionRequest request) async {
    try {
      final url = Uri.parse('$_baseUrl/transactions');
      print('BackendService: Submitting transaction for amount: ${request.amount}');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(request.toJson()),
      );

      print('BackendService: Transaction response status: ${response.statusCode}');
      print('BackendService: Transaction response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body) as Map<String, dynamic>;
        final transactionResponse = TransactionSuccessResponse.fromJson(jsonData);
        print('BackendService: Transaction successful: $transactionResponse');
        return transactionResponse;
      } else if (response.statusCode == 400 || response.statusCode == 404 || response.statusCode == 409) {
        // Parse error response
        try {
          final jsonData = json.decode(response.body) as Map<String, dynamic>;
          final errorResponse = TransactionFailureResponse.fromJson(jsonData);
          throw BackendException('Transaction failed: ${errorResponse.message}', response.statusCode);
        } catch (e) {
          // If parsing fails, use generic error
          throw BackendException('Transaction failed with status ${response.statusCode}', response.statusCode);
        }
      } else {
        throw BackendException('Unexpected response: ${response.statusCode}', response.statusCode);
      }
    } on http.ClientException catch (e) {
      print('BackendService: Network error during transaction: $e');
      throw BackendException('Network error: ${e.message}', 0);
    } on FormatException catch (e) {
      print('BackendService: JSON parsing error during transaction: $e');
      throw BackendException('Invalid response format: ${e.message}', 0);
    } catch (e) {
      print('BackendService: Unexpected error during transaction: $e');
      throw BackendException('Unexpected error: $e', 0);
    }
  }

  /// Check if the backend is reachable
  static Future<bool> isBackendReachable() async {
    try {
      // Try to reach a simple endpoint or use HEAD request to base URL
      final url = Uri.parse('$_baseUrl/terminals/test'); // Try a non-existent endpoint
      print('BackendService: Checking reachability at: $url');

      final response = await http.get(url).timeout(const Duration(seconds: 10));
      print('BackendService: Reachability response: ${response.statusCode}');

      // Accept 404 (endpoint doesn't exist) as sign server is reachable
      // Only fail on network errors, timeouts, etc.
      return response.statusCode >= 200 && response.statusCode < 500;
    } catch (e) {
      print('BackendService: Backend not reachable: $e');
      return false;
    }
  }
}

/// Custom exception for backend operations
class BackendException implements Exception {
  final String message;
  final int statusCode;

  const BackendException(this.message, this.statusCode);

  @override
  String toString() => 'BackendException: $message (Status: $statusCode)';
}
