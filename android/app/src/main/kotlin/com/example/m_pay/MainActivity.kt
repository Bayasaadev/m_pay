package com.example.m_pay

import android.Manifest
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.util.Log
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val POS_METHOD_CHANNEL = "qpos/method"
    private val POS_EVENT_CHANNEL = "qpos/event"
    private val LOCATION_PERMISSION_REQUEST = 1001

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Request required permissions for Bluetooth scanning
        requestRequiredPermissions()

        val streamer = PosEventStreamer()

        // Setup EventChannel for streaming hardware updates
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, POS_EVENT_CHANNEL)
            .setStreamHandler(streamer)

        // Setup MethodChannel for POS commands
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, POS_METHOD_CHANNEL)
            .setMethodCallHandler(PosMethodHandler(this, streamer))
    }

    private fun requestRequiredPermissions() {
        val permissionsToRequest = mutableListOf<String>()

        // Location permission required for Bluetooth scanning on Android < 12
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) {
            if (ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION)
                != PackageManager.PERMISSION_GRANTED) {
                permissionsToRequest.add(Manifest.permission.ACCESS_FINE_LOCATION)
            }
        }

        // Bluetooth permissions for Android 12+
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            if (ContextCompat.checkSelfPermission(this, Manifest.permission.BLUETOOTH_SCAN)
                != PackageManager.PERMISSION_GRANTED) {
                permissionsToRequest.add(Manifest.permission.BLUETOOTH_SCAN)
            }
            if (ContextCompat.checkSelfPermission(this, Manifest.permission.BLUETOOTH_CONNECT)
                != PackageManager.PERMISSION_GRANTED) {
                permissionsToRequest.add(Manifest.permission.BLUETOOTH_CONNECT)
            }
        }

        if (permissionsToRequest.isNotEmpty()) {
            Log.d("MainActivity", "Requesting permissions: $permissionsToRequest")
            ActivityCompat.requestPermissions(
                this,
                permissionsToRequest.toTypedArray(),
                LOCATION_PERMISSION_REQUEST
            )
        } else {
            Log.d("MainActivity", "All required permissions already granted")
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        when (requestCode) {
            LOCATION_PERMISSION_REQUEST -> {
                val allGranted = grantResults.all { it == PackageManager.PERMISSION_GRANTED }
                if (allGranted) {
                    Log.d("MainActivity", "All permissions granted")
                } else {
                    Log.w("MainActivity", "Some permissions denied - Bluetooth scanning may not work")
                    grantResults.forEachIndexed { index, result ->
                        if (result != PackageManager.PERMISSION_GRANTED) {
                            Log.w("MainActivity", "Permission denied: ${permissions[index]}")
                        }
                    }
                }
            }
        }
    }
}
