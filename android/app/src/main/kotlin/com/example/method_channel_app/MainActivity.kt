package com.example.method_channel_app

import android.os.Bundle
import android.widget.Toast
import android.app.AlertDialog
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.example.methodchannel/native"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "showToast" -> {
                    Toast.makeText(this, "Olá! Esse é um Toast nativo.", Toast.LENGTH_SHORT).show()
                    result.success(null)
                }
                "showAlertDialog" -> {
                    runOnUiThread {
                        AlertDialog.Builder(this)
                            .setTitle("Alerta Nativo")
                            .setMessage("Este é um AlertDialog exibido via código nativo Android!")
                            .setPositiveButton("OK") { dialog, _ ->
                                dialog.dismiss()
                            }
                            .show()
                    }
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }
}
