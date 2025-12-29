package com.example.m_pay

import android.content.Context
import com.dspread.xpos.QPOSService
import android.util.Log

/**
 * Singleton manager for the Dspread QPOS SDK.
 * Handles initialization and connection mode switching.
 */
object QPosManager {
    private const val TAG = "QPosManager"
    private var pos: QPOSService? = null
    
    // We'll keep a reference to the listener to avoid garbage collection
    private var currentListener: QPosListener? = null
    private var isInitialized = false

    /**
     * Initializes the SDK in a specific communication mode (e.g., Bluetooth).
     * This is idempotent - if already initialized, it will only update the listener.
     */
    fun init(context: Context, mode: QPOSService.CommunicationMode, listener: QPosListener) {
        if (isInitialized && pos != null) {
            Log.d(TAG, "SDK already initialized, updating listener only")
            // Update listener in case it changed (e.g., new Flutter engine)
            pos?.apply {
                initListener(listener)
                currentListener = listener
            }
            return
        }
        
        Log.d(TAG, "Initializing QPOS SDK in mode: $mode")
        
        pos = QPOSService.getInstance(context, mode)
        pos?.apply {
            setContext(context)
            initListener(listener)
            currentListener = listener
        }
        isInitialized = true
    }

    fun getService(): QPOSService? = pos

    fun isConnected(): Boolean {
        return pos?.isQposPresent ?: false
    }

    /**
     * Starts the BT scan.
     */
    fun scan(context: Context, timeout: Int) {
        Log.d(TAG, "Starting QPOS scan for $timeout seconds")
        pos?.scanQPos2Mode(context, timeout.toLong())
    }

    /**
     * Stops the ongoing BT scan.
     */
    fun stopScan() {
        Log.d(TAG, "Stopping QPOS scan")
        pos?.stopScanQPos2Mode()
    }

    /**
     * Connects to a Bluetooth device.
     */
    fun connect(auto: Boolean, bond: Int, address: String): Boolean {
        Log.d(TAG, "Connecting to Bluetooth device at $address (auto=$auto, bond=$bond)")
        return pos?.connectBluetoothDevice(auto, bond, address) ?: false
    }

    /**
     * Disconnects the Bluetooth device.
     */
    fun disconnect() {
        Log.d(TAG, "Disconnecting Bluetooth")
        pos?.disconnectBT()
    }

    /**
     * Starts the BLE scan.
     */
    fun scanBLE(timeout: Int) {
        Log.d(TAG, "Starting QPOS scan for $timeout seconds (BLE mode)")
        pos?.startScanQposBLE(timeout)
    }

    /**
     * Stops the ongoing BLE scan.
     */
    fun stopScanBLE() {
        Log.d(TAG, "Stopping QPOS scan (BLE mode)")
        pos?.stopScanQposBLE()
    }

    /**
     * Connects to a BLE device.
     */
    fun connectBLE(address: String): Boolean {
        Log.d(TAG, "Connecting to BLE device at $address")
        return pos?.connectBLE(address) ?: false
    }

    /**
     * Disconnects the BLE device.
     */
    fun disconnectBLE() {
        Log.d(TAG, "Disconnecting BLE")
        pos?.disconnectBT()
    }

    /**
     * Fetches the POS ID (Serial Number).
     */
    fun getPosId() {
        Log.d(TAG, "Fetching POS ID")
        pos?.getQposId()
    }

    /**
     * Fetches the Device Info (Battery, Hardware version, etc).
     */
    fun getPosInfo() {
        Log.d(TAG, "Fetching POS Info")
        pos?.getQposInfo()
    }

    /**
     * Sets the card trade mode (what types of cards are accepted).
     */
    fun setCardTradeMode(mode: QPOSService.CardTradeMode) {
        Log.d(TAG, "Setting card trade mode: $mode")
        pos?.setCardTradeMode(mode)
    }

    /**
     * Sets the transaction amount and parameters.
     */
    fun setAmount(amount: String, cashbackAmount: String, currencyCode: String, transactionType: QPOSService.TransactionType) {
        Log.d(TAG, "Setting amount: $amount $currencyCode, type: $transactionType")
        pos?.setAmount(amount, cashbackAmount, currencyCode, transactionType)
    }

    /**
     * Starts the transaction process.
     */
    fun doTrade(timeout: Int) {
        Log.d(TAG, "Starting trade with timeout: $timeout")
        pos?.doTrade(timeout)
    }

    fun stopTrade() {
        Log.d(TAG, "Stopping ongoing trade")
        pos?.cancelTrade()
    }

    fun sendPin(pin: String) {
        Log.d(TAG, "Sending PIN to SDK")
        // SDK expects PIN as ByteArray
        val pinBytes = pin.toByteArray(Charsets.UTF_8)
        pos?.sendPin(pinBytes)
    }

    fun sendOnlineProcessResult(issuerResponseTlv: String) {
        Log.d(TAG, "Sending online process result TLV: $issuerResponseTlv")
        pos?.sendOnlineProcessResult(issuerResponseTlv)
    }
}

