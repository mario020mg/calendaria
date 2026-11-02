package com.duastella.app

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var widgets: MethodChannel? = null

    // Opens Stripe Checkout in the browser for `BillingService`
    // (lib/services/billing_service.dart) without a url_launcher dependency.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "calendaria/browser")
            .setMethodCallHandler { call, result ->
                if (call.method != "openUrl") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val url = call.argument<String>("url")
                if (url.isNullOrEmpty()) {
                    result.success(false)
                    return@setMethodCallHandler
                }
                try {
                    startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                    result.success(true)
                } catch (e: ActivityNotFoundException) {
                    result.success(false)
                }
            }

        // App version and device for feedback reports
        // (lib/services/feedback_info.dart) without package_info_plus or
        // device_info_plus.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "calendaria/device")
            .setMethodCallHandler { call, result ->
                if (call.method != "info") {
                    result.notImplemented()
                    return@setMethodCallHandler
                }
                val pkg = packageManager.getPackageInfo(packageName, 0)
                val build = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                    pkg.longVersionCode.toString()
                } else {
                    @Suppress("DEPRECATION") pkg.versionCode.toString()
                }
                result.success(
                    mapOf(
                        "version" to (pkg.versionName ?: ""),
                        "build" to build,
                        "osVersion" to "Android ${Build.VERSION.RELEASE} (SDK ${Build.VERSION.SDK_INT})",
                        "manufacturer" to Build.MANUFACTURER,
                        "model" to Build.MODEL,
                    )
                )
            }

        // The Today widget (lib/services/today_widget.dart): stores today's
        // plan for `TodayWidgetProvider`, and hands Dart the block tapped.
        widgets = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "calendaria/widgets")
            .also {
                it.setMethodCallHandler { call, result ->
                    when (call.method) {
                        "updateToday" -> {
                            val json = call.arguments as? String
                            if (json != null) TodayWidgetProvider.store(applicationContext, json)
                            result.success(null)
                        }
                        // The Progress widget (lib/services/progress_widget.dart).
                        "updateProgress" -> {
                            val json = call.arguments as? String
                            if (json != null) ProgressWidgetProvider.store(applicationContext, json)
                            result.success(null)
                        }
                        // The Month widget (lib/services/month_widget.dart).
                        "updateMonth" -> {
                            val json = call.arguments as? String
                            if (json != null) MonthWidgetProvider.store(applicationContext, json)
                            result.success(null)
                        }
                        "takeLaunchBlock" -> result.success(takeBlock(intent))
                        else -> result.notImplemented()
                    }
                }
            }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val block = takeBlock(intent) ?: return
        widgets?.invokeMethod("openBlock", block)
    }

    // The widget block in [intent] as {blockId, day}, removed from the intent
    // so it is only opened once.
    private fun takeBlock(intent: Intent?): Map<String, Any>? {
        if (intent == null || !intent.hasExtra(TodayWidgetProvider.EXTRA_BLOCK_ID)) return null
        val id = intent.getIntExtra(TodayWidgetProvider.EXTRA_BLOCK_ID, 0)
        val day = intent.getStringExtra(TodayWidgetProvider.EXTRA_DAY) ?: return null
        intent.removeExtra(TodayWidgetProvider.EXTRA_BLOCK_ID)
        intent.removeExtra(TodayWidgetProvider.EXTRA_DAY)
        return mapOf("blockId" to id, "day" to day)
    }
}
