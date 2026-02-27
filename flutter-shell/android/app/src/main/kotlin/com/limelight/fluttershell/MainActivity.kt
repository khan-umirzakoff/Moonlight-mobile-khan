package com.limelight.fluttershell

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    companion object {
        private const val CHANNEL = "com.limelight.shell/bridge"
        private const val MOONLIGHT_PACKAGE = "com.limelight"
        private const val MOONLIGHT_HOST_LIST_ACTIVITY = "com.limelight.PcView"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "isNativeBridgeAvailable" -> {
                        result.success(isMoonlightAvailable())
                    }

                    "openHostList" -> {
                        openHostList(result)
                    }

                    "startStream" -> {
                        val args = call.arguments as? Map<*, *>
                        startStream(args, result)
                    }

                    "stopStream" -> {
                        // Stream lifecycle still runs in native Moonlight app.
                        result.success(true)
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private fun isMoonlightAvailable(): Boolean {
        val launchIntent = Intent().setClassName(
            MOONLIGHT_PACKAGE,
            MOONLIGHT_HOST_LIST_ACTIVITY,
        )
        return launchIntent.resolveActivity(packageManager) != null
    }

    private fun openHostList(result: MethodChannel.Result) {
        if (!isMoonlightAvailable()) {
            result.error(
                "moonlight_not_found",
                "Native Moonlight activity not found on this device.",
                null,
            )
            return
        }

        val launchIntent = Intent().setClassName(
            MOONLIGHT_PACKAGE,
            MOONLIGHT_HOST_LIST_ACTIVITY,
        )
        startActivity(launchIntent)
        result.success(true)
    }

    private fun startStream(
        args: Map<*, *>?,
        result: MethodChannel.Result,
    ) {
        if (!isMoonlightAvailable()) {
            result.error(
                "moonlight_not_found",
                "Native Moonlight activity not found on this device.",
                null,
            )
            return
        }

        val launchIntent = Intent().setClassName(
            MOONLIGHT_PACKAGE,
            MOONLIGHT_HOST_LIST_ACTIVITY,
        )

        args?.forEach { (key, value) ->
            val keyString = key as? String ?: return@forEach
            when (value) {
                is String -> launchIntent.putExtra(keyString, value)
                is Int -> launchIntent.putExtra(keyString, value)
                is Long -> launchIntent.putExtra(keyString, value)
                is Boolean -> launchIntent.putExtra(keyString, value)
                is Double -> launchIntent.putExtra(keyString, value)
                else -> {}
            }
        }

        startActivity(launchIntent)
        result.success(true)
    }
}
