package com.example.m_pay

import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import android.content.Context
import com.dspread.xpos.QPOSService
import com.example.m_pay.QPosListener
import android.util.Log

/**
 * Handles incoming MethodChannel calls from Flutter and routes them to QPosManager.
 */
class PosMethodHandler(private val context: Context, private val streamer: PosEventStreamer) : MethodChannel.MethodCallHandler {
    companion object {
        private const val TAG = "PosMethodHandler"
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "init" -> {
                Log.d(TAG, "Initializing POS SDK from Flutter")
                val listener = QPosListener { type, data ->
                    streamer.sendEvent(type, data)
                }
                QPosManager.init(context, QPOSService.CommunicationMode.BLUETOOTH, listener)
                result.success(true)
            }
            "scan" -> {
                val timeout = call.argument<Int>("timeout") ?: 30
                QPosManager.scan(context, timeout)
                result.success(true)
            }
            "stopScan" -> {
                QPosManager.stopScan()
                result.success(true)
            }
            "connect" -> {
                val address = call.argument<String>("address")
                if (address != null) {
                    Log.d(TAG, "Connecting to device: $address")                    
                    QPosManager.connect(true, 25, address)
                    result.success(true)
                } else {
                    result.error("INVALID_ADDRESS", "Address is required", null)
                }
            }
            "disconnect" -> {
                QPosManager.disconnect()
                result.success(true)
            }
            "scanBLE" -> {
                val timeout = call.argument<Int>("timeout") ?: 30
                QPosManager.scanBLE(timeout)
                result.success(true)
            }
            "stopScanBLE" -> {
                QPosManager.stopScanBLE()
                result.success(true)
            }
            "connectBLE" -> {
                val address = call.argument<String>("address")
                if (address != null) {
                    Log.d(TAG, "Connecting to device: $address")                    
                    QPosManager.connectBLE(address)
                    result.success(true)
                } else {
                    result.error("INVALID_ADDRESS", "Address is required", null)
                }
            }
            "disconnectBLE" -> {
                QPosManager.disconnectBLE()
                result.success(true)
            }            
            "setCardTradeMode" -> {
                val mode = call.argument<String>("mode") ?: "TAP_INSERT_CARD"
                // Convert string to CardTradeMode enum
                val cardMode = when (mode) {
                    "TAP_INSERT_CARD" -> QPOSService.CardTradeMode.TAP_INSERT_CARD
                    "ONLY_INSERT_CARD" -> QPOSService.CardTradeMode.ONLY_INSERT_CARD
                    "ONLY_TAP_CARD" -> QPOSService.CardTradeMode.ONLY_TAP_CARD
                    else -> QPOSService.CardTradeMode.TAP_INSERT_CARD
                }
                QPosManager.setCardTradeMode(cardMode)
                result.success(true)
            }
            "setAmount" -> {
                val amount = call.argument<String>("amount") ?: "0"
                val cashbackAmount = call.argument<String>("cashbackAmount") ?: ""
                val currencyCode = call.argument<String>("currencyCode") ?: "496"
                val transactionType = call.argument<String>("transactionType") ?: "PAYMENT"

                // Convert string to TransactionType enum
                val type = when (transactionType) {
                    "SALE" -> QPOSService.TransactionType.SALE
                    "PAYMENT" -> QPOSService.TransactionType.PAYMENT
                    "GOODS" -> QPOSService.TransactionType.GOODS
                    else -> QPOSService.TransactionType.PAYMENT
                }

                QPosManager.setAmount(amount, cashbackAmount, currencyCode, type)
                result.success(true)
            }
            "doTrade" -> {
                val timeout = call.argument<Int>("timeout") ?: 60
                QPosManager.doTrade(timeout)
                result.success(true)
            }
            "stopTrade" -> {
                QPosManager.stopTrade()
                result.success(true)
            }
            "getPosId" -> {
                QPosManager.getPosId()
                result.success(true)
            }
            "getPosInfo" -> {
                QPosManager.getPosInfo()
                result.success(true)
            }
            "sendPin" -> {
                val pin = call.argument<String>("pin") ?: ""
                QPosManager.sendPin(pin)
                result.success(true)
            }
            "sendOnlineProcessResult" -> {
                val tlv = call.argument<String>("issuerResponseTlv") ?: ""
                QPosManager.sendOnlineProcessResult(tlv)
                result.success(true)
            }
            "checkConnection" -> {
                val isConnected = QPosManager.isConnected()
                Log.d(TAG, "Connection check: $isConnected")
                result.success(isConnected)
            }
            else -> result.notImplemented()
        }
    }
}

